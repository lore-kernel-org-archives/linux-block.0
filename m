Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901135;
	b=Hocu5WtwUHX+595v0bjoI9dqX0SXdvdwPC7BBdN3ycwZx8fQmj/gm1ImvGvnHPy+bWh1
	 TJH5daukFdBlTKeSyGs0yQ9+xuSBJhnNUOXNWuzKygG6LJ8H3652KkLkw5mW6CTQQMK9M
	 iWIBIfyNYTlyfg5cqkXawG1MSFnPuEgCqrAE6v1AadCXd9olqeqW+OMlLtbkez4xPR/3W
	 VP6XFtS03kZL9R+B4hJ3GhdM779n5PU+UPCZkk2uXHkjaF3B4W1/Euq1wsyjvPjEMQGgk
	 enVBV8RD989gfxiMQHn+UEu8OKeevz7ZfbDjX/eaHjetMgxBeZ8xVjDLXW4MOXD90gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901135;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=jnmO+84d3M4UDYgUQrjbwCSdkOWqEZQWrQPzMb4TSvc=;
	b=5lzAXztPBQPwoqgslGvlF2gEEzZ4wvqCfsU7TEBDI4j0UWXIcyuhDOrSXB++ca4EPtht
	 Jn1O1KI6RCG2Kck5Nu1YELKtJ+CUm+pQebGjIEDDQT/kbi4/uqPMn91vAyFSnDhyynKax
	 7e1aaUEG1rXJ6cANkf67bfDT+LeQyS8LXZ9A0NgCcb6zbN+g5kmgNq+NDcyN4njibsy7u
	 L85ZZ5ld4sMw/rMZ0PK5gocSjpaArtsYL9gG0wlpG8Fi07TxtXpLFTb+bjUprlS8dVCmp
	 ZpSdMTgQQBFknGEN4YZMPzAzhNKYU/T0MJ41+i4L/VXTDnqneov4CW3pMyOWcC7v/PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7970D606A334;
	Tue, 22 Dec 2026 00:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7970D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jtcFj6Yx7z22rn;
	Tue, 22 Dec 2026 08:58:49 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Xiubo Li <xiubo.li@clyso.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v3 0/3] rbd: add "full-force" unmap option
Date: Tue, 22 Dec 2026 08:58:46 +0800
X-Mailer: git-send-email 2.48.1
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Tue, 22 Dec 2026 08:58:50 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B29CB49.002 by FangMail milter!
X-FangMail-Envelope: 1797901130/4jtcFj6Yx7z22rn/6B29CB49.002/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1797901130.6B29CB49.002
X-FangMail-Outinfo: 1797901130/6B29CB49.002/4jtcFj6Yx7z22rn/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1797901130.6B29CB49.002.4jtcFj6Yx7z22rn@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B29CB49.002/4jtcFj6Yx7z22rn

This series adds a "full-force" unmap option to
/sys/bus/rbd/remove{,_single_major} so an rbd mapping can be torn down
unconditionally even when the Ceph cluster is permanently inaccessible
with in-flight I/O or active exclusive-lock/watch/MON requests.

Changes in v3:
- Rebase onto ceph-client/testing (52117d176e39), resolving the
  __submit_request() conflict with sparse_read_overflows().
- Split into 3 patches as suggested by Xiubo Li:
  1. Standalone ceph_osdc_unwatch() allocation-failure fix.
  2. libceph per-owner ceph_abort_ctx and abortable OSD/MON/cls_lock
     helpers.
  3. rbd "full-force" unmap option and sysfs ABI documentation.
- Keep the existing blk_mq_freeze_queue()/blk_mq_unfreeze_queue() around
  blk_mark_disk_dead() in do_rbd_remove() so plain "force" behavior is
  unchanged.
- Clarify in the commit message and Documentation/ABI/testing/sysfs-bus-rbd
  that "full-force" intentionally leaves any held exclusive lock and
  watch on the OSD to keep aborted writes fenced, so the next lock owner
  will blocklist the client address (affecting sibling mappings sharing
  the same ceph_client unless mapped with "noshare").

Changes in v2:
- Cancel the linger locally and drop the caller's reference on both
  allocation failure paths in ceph_osdc_unwatch() (spotted by Alex
  Markuze).

Daolong Zhang (3):
  libceph: cancel linger on ceph_osdc_unwatch() allocation failure
  libceph: add per-owner abort context and abortable helpers
  rbd: add "full-force" unmap option

 Documentation/ABI/testing/sysfs-bus-rbd |  16 +-
 drivers/block/rbd.c                     | 217 +++++++++++++++++++-----
 include/linux/ceph/cls_lock_client.h    |  15 +-
 include/linux/ceph/libceph.h            |   3 +
 include/linux/ceph/mon_client.h         |  12 ++
 include/linux/ceph/osd_client.h         |  22 ++-
 include/linux/ceph/types.h              |  16 ++
 net/ceph/ceph_common.c                  |  55 +++++-
 net/ceph/cls_lock_client.c              |  29 ++--
 net/ceph/mon_client.c                   | 135 +++++++++++----
 net/ceph/osd_client.c                   | 196 +++++++++++++++++----
 11 files changed, 586 insertions(+), 130 deletions(-)

-- 
2.48.1
