Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419716;
	b=0xcE1IaYWdPlOl6Oaxle4uH/sdoPxqjGz4WxYDW2utmwSPnxlJyaB9FaHk0/8MyZ7pOi
	 j8S3LO4j9pHU+578SGXgMkAXsoxeKu4lhorz1HXosuy1t7dMSr0nGn9lx/SFCq85dPsR6
	 O6yNlia+3N2kQGGkJ2BvD/OCzVBoD0J7tqo0F/GI6/jyBE620b3eV6kzgDkBIp4DKd0Q4
	 H64/S00iXXN5SVvxCuq2W2eTEcUhTwiYQAD2lqeM6GHhy7TxJN30q4KWvWn8Jog5RTAvI
	 V9CtJ57r98xW/6gJlR+Gf90SHtOxgOR6qx/vHJnB1yn5P2p0t8LEhn4QlCNa3pd4d7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419716;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=fRcwzhA9vYLBaQMDVehAgGAbHZVB8MiNtzKsJ/HIcmg=;
	b=Ml68Lbq1SwJyBbtZvvVMAd4cX5ZQuUzHhrTwNCH9P2p04jnfcKzzbILsfql+MnzlDQ3J
	 ProkEo5COrpQ2syO+tI84Ia5y4YhC1A9Su8CBWdeu495byprUfFuk+VWz7padbThyYz7w
	 TfK3YmN5i1DnMC3Fa4Mt3mmmCaJsvteJeNZS2N/hN9S5XMrbUD3kqaI4edQQDAVRxQ+fZ
	 hbGf7mcUBwrytMVSgop1m4SvVdoJteL/VaqljkR1HbUwrtaJsacnHfx3g1gxGg6p1TGCf
	 FkcAQn/Pln5wgDKmu1RJdVf/fgDo73btllokr/wzSCwSum/J3kogr4nn7HLlTKtrRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2317D606A32A;
	Mon, 28 Dec 2026 01:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2317D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jyJ2L1kvPzf7R;
	Mon, 28 Dec 2026 09:01:46 +0800 (CST)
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
Subject: [PATCH v5 0/3] rbd: add "full-force" unmap option
Date: Mon, 28 Dec 2026 09:01:42 +0800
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
X-SOURCE-IP: 221.226.109.28 unknown Mon, 28 Dec 2026 09:01:46 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B31B4FA.000 by FangMail milter!
X-FangMail-Envelope: 1798419706/4jyJ2L1kvPzf7R/6B31B4FA.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798419706.6B31B4FA.000
X-FangMail-Outinfo: 1798419706/6B31B4FA.000/4jyJ2L1kvPzf7R/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798419706.6B31B4FA.000.4jyJ2L1kvPzf7R@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B31B4FA.000/4jyJ2L1kvPzf7R

This series adds a "full-force" unmap option to
/sys/bus/rbd/remove{,_single_major} so an already mapped rbd device can
be torn down even when the Ceph cluster is permanently inaccessible with
in-flight I/O or active exclusive-lock/watch/MON requests.

Changes in v5 (addressing Xiubo Li's v4 review):
- Rebase onto current ceph-client/testing (8b09d6b21963).
- Patch 2: Finish leftover async generic requests (such as map checks
  from ceph_monc_get_version_async()) in ceph_monc_stop() so aborting
  the last user of a client while the MON is unreachable does not hit
  WARN_ON(!RB_EMPTY_ROOT(&monc->generic_request_tree)) or leak ceph_msg
  objects on rmmod.
- Patch 3: Replace the shared global rbd_wq with a per-mapped-device
  io_wq (shared with its parent images) so sibling mappings blocked on
  exclusive lock acquisition cannot starve the target device's I/O
  workers during blk_mq_freeze_queue().
- Patch 3: Update Documentation/ABI/testing/sysfs-bus-rbd to note that
  "full-force" applies only to already mapped devices (not an unfinished
  initial map), and clarify that mapping with "noshare" beforehand (not
  on the subsequent remap) is what isolates sibling mappings from a
  later blocklist.
- Patch 3: Mention in the changelog that a concurrent plain remove
  during teardown now returns -EBUSY if open (or -EINPROGRESS if not
  open), and that malformed options like "<id> forceXYZ" are now
  rejected with -EINVAL.
- Patch 1 is unchanged from v4.

Changes in v4:
- Patch 3: Clarify in sysfs-bus-rbd and the changelog that writes
  failing with EIO may still reach the image before blocklisting, that
  the watch stays until timeout while the exclusive lock stays until
  broken, and that this also applies on a healthy cluster.
- Patch 3: Document the list_del_init() deferral side effect and remove
  the now-unused ceph_osdc_flush_notifies().

Changes in v3:
- Rebase onto ceph-client/testing, split into 3 patches, restore
  blk_mq_freeze_queue()/blk_mq_unfreeze_queue() around
  blk_mark_disk_dead(), and document exclusive-lock / blocklist
  semantics.

Changes in v2:
- Cancel the linger locally and drop the caller's reference on both
  allocation failure paths in ceph_osdc_unwatch() (spotted by Alex
  Markuze).

Daolong Zhang (3):
  libceph: cancel linger on ceph_osdc_unwatch() allocation failure
  libceph: add per-owner abort context and abortable helpers
  rbd: add "full-force" unmap option

 Documentation/ABI/testing/sysfs-bus-rbd |  29 ++-
 drivers/block/rbd.c                     | 248 ++++++++++++++++++------
 include/linux/ceph/cls_lock_client.h    |  15 +-
 include/linux/ceph/libceph.h            |   3 +
 include/linux/ceph/mon_client.h         |  12 ++
 include/linux/ceph/osd_client.h         |  23 ++-
 include/linux/ceph/types.h              |  16 ++
 net/ceph/ceph_common.c                  |  55 +++++-
 net/ceph/cls_lock_client.c              |  29 ++-
 net/ceph/mon_client.c                   | 145 +++++++++++---
 net/ceph/osd_client.c                   | 197 +++++++++++++++----
 11 files changed, 616 insertions(+), 156 deletions(-)

-- 
2.48.1
