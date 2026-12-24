Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075930;
	b=JdXJWGi47NXI69O5XEUmfDdg/9OHN8vFAgWcLhtB7+2p7/tdZDyTjutBlpLdF5QwyufZ
	 sdDONg445sCmUU50Kx9fvWH+tqRNIDjc/x7Un4JpEdLji3iBZw5MawBVQscMobdF2Ejcu
	 Re75rgERjyeG348BxzJdgiLWzhekL1daRed+5xbG6dPUv/3Zgv7G/2QfWzVGk/W19H2TH
	 p36XHojMmS3JdPgH7eZdBKeTXTQUGdBSt336DvEHYpfXuJSMTUFsrEk6qE1Z4FfGGZ1gk
	 PXelgl8yl+DGMo2SiNnVkb1nzLH+AvgdXequbI10A3trG5JQpzjE6+hapvrLdwEWbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075930;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=zZ/kojn7CEaWz9/6eEYX/Bmwyji+cvo120EvU3Fahho=;
	b=JkhFfVJmEy4k167sEEMbsJFD2x1ox0Evn4xkA90UcGuPpF+rjRy/ZBtTHEi403fRj0Y4
	 ht2tQ8cJcGqMUQcXx3RIJzfrx3/ajmv+mi6EtoAQD77mUnpMBoV+MC4Zos9y/UpQDonuM
	 OR74pl4XoTPDu8YeGmo96YUD9uZu/SB/qoszbdsAHvvBIp8tQUPLMpexbfb48m2FaegCA
	 1H8AUpdbDyb4dG6ZH0OEAqi+xVrOVoikVvhyDX+OSPRWSCrz+F0ELLxhlUVpksasdlb9E
	 CFcTLeGfM98t2mn8ZSK0DdDl0gAQkjfqbkG9D0KRUXg/296d9UsUWZC5BizrxIwbI4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F62B606A337;
	Thu, 24 Dec 2026 01:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F62B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jvrv31qxFz3sxB;
	Thu, 24 Dec 2026 09:31:59 +0800 (CST)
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
Subject: [PATCH v4 0/3] rbd: add "full-force" unmap option
Date: Thu, 24 Dec 2026 09:31:55 +0800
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
X-SOURCE-IP: 221.226.109.28 unknown Thu, 24 Dec 2026 09:31:59 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2C760F.000 by FangMail milter!
X-FangMail-Envelope: 1798075919/4jvrv31qxFz3sxB/6B2C760F.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798075919.6B2C760F.000
X-FangMail-Outinfo: 1798075919/6B2C760F.000/4jvrv31qxFz3sxB/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798075919.6B2C760F.000.4jvrv31qxFz3sxB@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2C760F.000/4jvrv31qxFz3sxB

This series adds a "full-force" unmap option to
/sys/bus/rbd/remove{,_single_major} so an rbd mapping can be torn down
unconditionally even when the Ceph cluster is permanently inaccessible
with in-flight I/O or active exclusive-lock/watch/MON requests.

Changes in v4 (addressing Xiubo Li's v3 review):
- Patch 3: Clarify in Documentation/ABI/testing/sysfs-bus-rbd and the
  changelog that:
  - writes failing with EIO after "full-force" may still reach the image
    before the client is blocklisted (and without exclusive-lock nothing
    blocklists the client);
  - any held watch stays on the OSD until it times out, while any held
    exclusive lock remains until the next lock owner breaks it and
    blocklists the client;
  - this also happens on a healthy cluster, and mapping the same image
    again on the same host without "noshare" fails with ESHUTDOWN and
    takes down sibling mappings sharing the same ceph_client.
- Patch 3: Document in the changelog that moving list_del_init() to
  after rbd_dev_image_release() causes a concurrent plain or "force"
  remove during teardown to return -EINPROGRESS instead of -ENOENT.
- Patch 3: Remove the now-unused ceph_osdc_flush_notifies().
- Patches 1 and 2 are unchanged from v3.

Changes in v3:
- Rebase onto ceph-client/testing (52117d176e39), resolving the
  __submit_request() conflict with sparse_read_overflows().
- Split into 3 patches: standalone ceph_osdc_unwatch() fix, libceph
  abort context helpers, and rbd "full-force" unmap option.
- Keep blk_mq_freeze_queue()/blk_mq_unfreeze_queue() around
  blk_mark_disk_dead() in do_rbd_remove().
- Clarify exclusive-lock / shared-client blocklist behavior.

Changes in v2:
- Cancel the linger locally and drop the caller's reference on both
  allocation failure paths in ceph_osdc_unwatch() (spotted by Alex
  Markuze).

Daolong Zhang (3):
  libceph: cancel linger on ceph_osdc_unwatch() allocation failure
  libceph: add per-owner abort context and abortable helpers
  rbd: add "full-force" unmap option

 Documentation/ABI/testing/sysfs-bus-rbd |  24 ++-
 drivers/block/rbd.c                     | 217 +++++++++++++++++++-----
 include/linux/ceph/cls_lock_client.h    |  15 +-
 include/linux/ceph/libceph.h            |   3 +
 include/linux/ceph/mon_client.h         |  12 ++
 include/linux/ceph/osd_client.h         |  23 ++-
 include/linux/ceph/types.h              |  16 ++
 net/ceph/ceph_common.c                  |  55 +++++-
 net/ceph/cls_lock_client.c              |  29 ++--
 net/ceph/mon_client.c                   | 135 +++++++++++----
 net/ceph/osd_client.c                   | 197 +++++++++++++++++----
 11 files changed, 589 insertions(+), 137 deletions(-)

-- 
2.48.1
