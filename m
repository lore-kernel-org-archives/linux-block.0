Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816733;
	b=aee3kCbQgR2XgjACKXHFrbW52wRVmbFHO+3jKwh6GEtC6NoeAhr/4bhIvk3wLx7TkJwh
	 XmaZTLhT8W+aLeUEga4/j6bIahMYLa0yBoaM16wQMb+h7viP145Z6zJYpWGkBZvR754TK
	 BPQQGepBctYnylrqsMOdhq6UiBQ/fXKvsrXPXazLAcC7+2xJJLgXZmGl0gYKuOWznL+cF
	 HIEuQB0I8UxdEot+PplCBCbvxVFofXYZuUH8+uxiIB3HUWDvlcH3txXDpWAjoOaVzcc47
	 DVDvEipOXWpNRcNgicYxUct6B1M1qooDpZ7LaPzTiAetLeE0EKHx3O4TSTJm5O19r0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816733;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=a7Y4EdshD+SzIkS5DFOrgLqfGvv6awa3k6RtNUyzYx4=;
	b=rjParAH6pvWXq8PNKxZOnz0kVh+2vi1udMK8uXgV2SzKpTKDDs+h+xBC3srlZOohOj3a
	 cmOE8wju90/hJDo5cyH3djW4CXRrJu3I24QhvGKbJolSNKHThc2xvC/fFdM1dspZ7jvfM
	 uLSH+LEZcVO0sRDhWKXfguSkXjrI0hRkN26baDbSaB0i/tjOVwLRS9Zo4llROtwxsuWLa
	 Q39Bo4nK9ZkYxZECHOOHmFP+qd108u2oa2nLqkFepSeyJzCs5HTaoXnnuM3Ntl/2sknVv
	 RuhRwozgul+dWmxh5NPcCxwLsTkVX2JrfPveHtClkLOftPNZaPOBebSun6YQ5/3BRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AEC606A31A;
	Mon, 21 Dec 2026 01:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01AEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jt12T1CB8z76J1;
	Mon, 21 Dec 2026 09:32:01 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v2] rbd: add "full-force" unmap option
Date: Mon, 21 Dec 2026 09:32:00 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1797616882.6B2574F1.002.4jrb7Q5zzhzc68@fangwg01>
References: <1797616882.6B2574F1.002.4jrb7Q5zzhzc68@fangwg01>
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
X-SOURCE-IP: 221.226.109.28 unknown Mon, 21 Dec 2026 09:32:01 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B288190.00F by FangMail milter!
X-FangMail-Envelope: 1797816721/4jt12T1CB8z76J1/6B288190.00F/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1797816721.6B288190.00F
X-FangMail-Outinfo: 1797816721/6B288190.00F/4jt12T1CB8z76J1/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1797816723.6B288190.00F.4jt12T1CB8z76J1@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B288190.00F/4jt12T1CB8z76J1

Currently there is no way to unmap an rbd device if the Ceph cluster
becomes permanently inaccessible while I/O or lock/watch/mon requests
are in flight, because "force" still waits for running requests to
complete.

Add a "full-force" option to /sys/bus/rbd/remove{,_single_major} that
implies "force" and aborts all in-flight and new requests for the
target device (and its parent chain):

- Add a refcounted per-owner struct ceph_abort_ctx and abortable
  OSD/linger/MON helpers in libceph so a single rbd device can be
  aborted without affecting other devices sharing the same rbd_client.
- Add RBD_DEV_FLAG_ABORTING and rbd_dev_abort() to fail I/O, cancel
  watch/unlock locally, and rescue mappings stuck in REMOVING.
- Call blk_mark_disk_dead() directly before del_gendisk() instead of
  wrapping it in blk_mq_freeze_queue()/blk_mq_unfreeze_queue().

Link: https://tracker.ceph.com/issues/47808
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
Changes in v2:
- In ceph_osdc_unwatch(), cancel the linger locally and drop the caller's
  reference when request or message allocation fails, preventing queued
  watch notifications from running after rbd_unregister_watch() returns
  (spotted by Alex Markuze).

 Documentation/ABI/testing/sysfs-bus-rbd |   9 +-
 drivers/block/rbd.c                     | 225 ++++++++++++++++++------
 include/linux/ceph/cls_lock_client.h    |  15 +-
 include/linux/ceph/libceph.h            |   3 +
 include/linux/ceph/mon_client.h         |  12 ++
 include/linux/ceph/osd_client.h         |  22 ++-
 include/linux/ceph/types.h              |  16 ++
 net/ceph/ceph_common.c                  |  55 +++++-
 net/ceph/cls_lock_client.c              |  29 +--
 net/ceph/mon_client.c                   | 135 ++++++++++----
 net/ceph/osd_client.c                   | 196 ++++++++++++++++++---
 11 files changed, 579 insertions(+), 138 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-rbd b/Documentation/ABI/testing/sysfs-bus-rbd
index 417a2fe21be1..d24cd784e62e 100644
--- a/Documentation/ABI/testing/sysfs-bus-rbd
+++ b/Documentation/ABI/testing/sysfs-bus-rbd
@@ -23,17 +23,24 @@ Contact:	Sage Weil <sage@newdream.net>
 Description:
 		(WO) Remove rbd block device.
 
-		Usage: <dev-id> [force]
+		Usage: <dev-id> [force|full-force]
 
 		Example::
 
 		 $ echo 2 > /sys/bus/rbd/remove
+		 $ echo "2 full-force" > /sys/bus/rbd/remove
 
 		Optional "force" argument which when passed will wait for
 		running requests and then unmap the image. Requests sent to the
 		driver after initiating the removal will be failed. (August
 		2016, since 4.9.)
 
+		Optional "full-force" argument which implies "force" and
+		additionally aborts all in-flight I/O, exclusive lock, watch,
+		and monitor requests for the device, allowing unconditional
+		unmapping even when the cluster is permanently inaccessible
+		(discarding any dirty pages).
+
 
 What:		/sys/bus/rbd/add_single_major
 Date:		Dec, 2013
diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 271deefab851..d5404eece110 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -387,6 +387,7 @@ struct rbd_device {
 
 	u32			image_format;	/* Either 1 or 2 */
 	struct rbd_client	*rbd_client;
+	struct ceph_abort_ctx	*abort_ctx;
 
 	char			name[DEV_NAME_LEN]; /* blkdev name, e.g. rbd3 */
 
@@ -449,6 +450,7 @@ struct rbd_device {
 	/* sysfs related */
 	struct device		dev;
 	unsigned long		open_count;	/* protected by lock */
+	struct completion	remove_done;
 };
 
 /*
@@ -460,6 +462,7 @@ enum rbd_dev_flags {
 	RBD_DEV_FLAG_EXISTS,	/* rbd_dev_device_setup() ran */
 	RBD_DEV_FLAG_REMOVING,	/* this mapping is being removed */
 	RBD_DEV_FLAG_READONLY,  /* -o ro or snapshot */
+	RBD_DEV_FLAG_ABORTING,	/* full-force: abort all IO and state */
 };
 
 static DEFINE_MUTEX(client_mutex);	/* Serialize client creation */
@@ -1432,6 +1435,7 @@ __rbd_obj_add_osd_request(struct rbd_obj_request *obj_req,
 	list_add_tail(&req->r_private_item, &obj_req->osd_reqs);
 	req->r_callback = rbd_osd_req_callback;
 	req->r_priv = obj_req;
+	req->r_abort_ctx = ceph_abort_ctx_get(rbd_dev->abort_ctx);
 
 	/*
 	 * Data objects may be stored in a separate pool, but always in
@@ -1731,7 +1735,8 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 again:
 	ret = ceph_cls_lock(osdc, &oid, &rbd_dev->header_oloc, RBD_LOCK_NAME,
-			    CEPH_CLS_LOCK_EXCLUSIVE, "", "", "", 0);
+			    CEPH_CLS_LOCK_EXCLUSIVE, "", "", "", 0,
+			    rbd_dev->abort_ctx);
 	if (ret != -EBUSY || broke_lock) {
 		if (ret == -EEXIST)
 			ret = 0; /* already locked by myself */
@@ -1742,7 +1747,7 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_lock_info(osdc, &oid, &rbd_dev->header_oloc,
 				 RBD_LOCK_NAME, &lock_type, &lock_tag,
-				 &lockers, &num_lockers);
+				 &lockers, &num_lockers, rbd_dev->abort_ctx);
 	if (ret) {
 		if (ret == -ENOENT)
 			goto again;
@@ -1760,7 +1765,7 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_break_lock(osdc, &oid, &rbd_dev->header_oloc,
 				  RBD_LOCK_NAME, lockers[0].id.cookie,
-				  &lockers[0].id.name);
+				  &lockers[0].id.name, rbd_dev->abort_ctx);
 	ceph_free_lockers(lockers, num_lockers);
 	if (ret) {
 		if (ret == -ENOENT)
@@ -1780,10 +1785,13 @@ static void rbd_object_map_unlock(struct rbd_device *rbd_dev)
 	CEPH_DEFINE_OID_ONSTACK(oid);
 	int ret;
 
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+		return;
+
 	rbd_object_map_name(rbd_dev, CEPH_NOSNAP, &oid);
 
 	ret = ceph_cls_unlock(osdc, &oid, &rbd_dev->header_oloc, RBD_LOCK_NAME,
-			      "");
+			      "", rbd_dev->abort_ctx);
 	if (ret && ret != -ENOENT)
 		rbd_warn(rbd_dev, "failed to unlock object map: %d", ret);
 }
@@ -1841,7 +1849,7 @@ static int __rbd_object_map_load(struct rbd_device *rbd_dev)
 	rbd_object_map_name(rbd_dev, rbd_dev->spec->snap_id, &oid);
 	ret = ceph_osdc_call(osdc, &oid, &rbd_dev->header_oloc,
 			     "rbd", "object_map_load", CEPH_OSD_FLAG_READ,
-			     NULL, 0, pages, &reply_len);
+			     NULL, 0, pages, &reply_len, rbd_dev->abort_ctx);
 	if (ret)
 		goto out;
 
@@ -2074,6 +2082,7 @@ static int rbd_object_map_update(struct rbd_obj_request *obj_req, u64 snap_id,
 	list_add_tail(&req->r_private_item, &obj_req->osd_reqs);
 	req->r_callback = rbd_object_map_callback;
 	req->r_priv = obj_req;
+	req->r_abort_ctx = ceph_abort_ctx_get(rbd_dev->abort_ctx);
 
 	rbd_object_map_name(rbd_dev, snap_id, &req->r_base_oid);
 	ceph_oloc_copy(&req->r_base_oloc, &rbd_dev->header_oloc);
@@ -3468,6 +3477,9 @@ static int rbd_img_exclusive_lock(struct rbd_img_request *img_req)
 	if (!need_exclusive_lock(img_req))
 		return 1;
 
+	if (unlikely(test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)))
+		return -EIO;
+
 	if (rbd_lock_add_request(img_req))
 		return 1;
 
@@ -3686,7 +3698,7 @@ static int rbd_lock(struct rbd_device *rbd_dev)
 	format_lock_cookie(rbd_dev, cookie);
 	ret = ceph_cls_lock(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			    RBD_LOCK_NAME, CEPH_CLS_LOCK_EXCLUSIVE, cookie,
-			    RBD_LOCK_TAG, "", 0);
+			    RBD_LOCK_TAG, "", 0, rbd_dev->abort_ctx);
 	if (ret && ret != -EEXIST)
 		return ret;
 
@@ -3700,21 +3712,27 @@ static int rbd_lock(struct rbd_device *rbd_dev)
 static void rbd_unlock(struct rbd_device *rbd_dev)
 {
 	struct ceph_osd_client *osdc = &rbd_dev->rbd_client->client->osdc;
+	bool aborting = test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags);
 	int ret;
 
 	WARN_ON(!__rbd_is_lock_owner(rbd_dev) ||
 		rbd_dev->lock_cookie[0] == '\0');
 
-	ret = ceph_cls_unlock(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
-			      RBD_LOCK_NAME, rbd_dev->lock_cookie);
-	if (ret && ret != -ENOENT)
-		rbd_warn(rbd_dev, "failed to unlock header: %d", ret);
+	if (!aborting) {
+		ret = ceph_cls_unlock(osdc, &rbd_dev->header_oid,
+				      &rbd_dev->header_oloc, RBD_LOCK_NAME,
+				      rbd_dev->lock_cookie,
+				      rbd_dev->abort_ctx);
+		if (ret && ret != -ENOENT)
+			rbd_warn(rbd_dev, "failed to unlock header: %d", ret);
+	}
 
 	/* treat errors as the image is unlocked */
 	rbd_dev->lock_state = RBD_LOCK_STATE_UNLOCKED;
 	rbd_dev->lock_cookie[0] = '\0';
 	rbd_set_owner_cid(rbd_dev, &rbd_empty_cid);
-	queue_work(rbd_dev->task_wq, &rbd_dev->released_lock_work);
+	if (!aborting)
+		queue_work(rbd_dev->task_wq, &rbd_dev->released_lock_work);
 }
 
 static int __rbd_notify_op_lock(struct rbd_device *rbd_dev,
@@ -3738,7 +3756,8 @@ static int __rbd_notify_op_lock(struct rbd_device *rbd_dev,
 
 	return ceph_osdc_notify(osdc, &rbd_dev->header_oid,
 				&rbd_dev->header_oloc, buf, buf_size,
-				RBD_NOTIFY_TIMEOUT, preply_pages, preply_len);
+				RBD_NOTIFY_TIMEOUT, preply_pages, preply_len,
+				rbd_dev->abort_ctx);
 }
 
 static void rbd_notify_op_lock(struct rbd_device *rbd_dev,
@@ -3752,6 +3771,9 @@ static void rbd_notify_acquired_lock(struct work_struct *work)
 	struct rbd_device *rbd_dev = container_of(work, struct rbd_device,
 						  acquired_lock_work);
 
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+		return;
+
 	rbd_notify_op_lock(rbd_dev, RBD_NOTIFY_OP_ACQUIRED_LOCK);
 }
 
@@ -3760,6 +3782,9 @@ static void rbd_notify_released_lock(struct work_struct *work)
 	struct rbd_device *rbd_dev = container_of(work, struct rbd_device,
 						  released_lock_work);
 
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+		return;
+
 	rbd_notify_op_lock(rbd_dev, RBD_NOTIFY_OP_RELEASED_LOCK);
 }
 
@@ -3893,7 +3918,8 @@ static struct ceph_locker *get_lock_owner_info(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_lock_info(osdc, &rbd_dev->header_oid,
 				 &rbd_dev->header_oloc, RBD_LOCK_NAME,
-				 &lock_type, &lock_tag, &lockers, &num_lockers);
+				 &lock_type, &lock_tag, &lockers, &num_lockers,
+				 rbd_dev->abort_ctx);
 	if (ret) {
 		rbd_warn(rbd_dev, "failed to get header lockers: %d", ret);
 		return ERR_PTR(ret);
@@ -3956,7 +3982,7 @@ static int find_watcher(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_list_watchers(osdc, &rbd_dev->header_oid,
 				      &rbd_dev->header_oloc, &watchers,
-				      &num_watchers);
+				      &num_watchers, rbd_dev->abort_ctx);
 	if (ret) {
 		rbd_warn(rbd_dev, "failed to get watchers: %d", ret);
 		return ret;
@@ -4038,8 +4064,9 @@ static int rbd_try_lock(struct rbd_device *rbd_dev)
 		rbd_warn(rbd_dev, "breaking header lock owned by %s%llu",
 			 ENTITY_NAME(locker->id.name));
 
-		ret = ceph_monc_blocklist_add(&client->monc,
-					      &locker->info.addr);
+		ret = ceph_monc_blocklist_add_abortable(&client->monc,
+							&locker->info.addr,
+							rbd_dev->abort_ctx);
 		if (ret) {
 			rbd_warn(rbd_dev, "failed to blocklist %s%llu: %d",
 				 ENTITY_NAME(locker->id.name), ret);
@@ -4048,7 +4075,8 @@ static int rbd_try_lock(struct rbd_device *rbd_dev)
 
 		ret = ceph_cls_break_lock(&client->osdc, &rbd_dev->header_oid,
 					  &rbd_dev->header_oloc, RBD_LOCK_NAME,
-					  locker->id.cookie, &locker->id.name);
+					  locker->id.cookie, &locker->id.name,
+					  rbd_dev->abort_ctx);
 		if (ret && ret != -ENOENT) {
 			rbd_warn(rbd_dev, "failed to break header lock: %d",
 				 ret);
@@ -4110,6 +4138,11 @@ static int rbd_try_acquire_lock(struct rbd_device *rbd_dev)
 		return 0;
 	}
 
+	if (unlikely(test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))) {
+		ret = -EIO;
+		goto out;
+	}
+
 	ret = rbd_try_lock(rbd_dev);
 	if (ret < 0) {
 		rbd_warn(rbd_dev, "failed to acquire lock: %d", ret);
@@ -4155,7 +4188,11 @@ static void rbd_acquire_lock(struct work_struct *work)
 	}
 
 	ret = rbd_request_lock(rbd_dev);
-	if (ret == -ETIMEDOUT) {
+	if (unlikely(test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))) {
+		down_write(&rbd_dev->lock_rwsem);
+		wake_lock_waiters(rbd_dev, -EIO);
+		up_write(&rbd_dev->lock_rwsem);
+	} else if (ret == -ETIMEDOUT) {
 		goto again; /* treat this as a dead client */
 	} else if (ret == -EROFS) {
 		rbd_warn(rbd_dev, "peer will not release lock");
@@ -4397,7 +4434,7 @@ static void __rbd_acknowledge_notify(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_notify_ack(osdc, &rbd_dev->header_oid,
 				   &rbd_dev->header_oloc, notify_id, cookie,
-				   buf, buf_size);
+				   buf, buf_size, rbd_dev->abort_ctx);
 	if (ret)
 		rbd_warn(rbd_dev, "acknowledge_notify failed: %d", ret);
 }
@@ -4486,6 +4523,9 @@ static void rbd_watch_errcb(void *arg, u64 cookie, int err)
 {
 	struct rbd_device *rbd_dev = arg;
 
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+		return;
+
 	rbd_warn(rbd_dev, "encountered watch error: %d", err);
 
 	down_write(&rbd_dev->lock_rwsem);
@@ -4497,7 +4537,9 @@ static void rbd_watch_errcb(void *arg, u64 cookie, int err)
 		__rbd_unregister_watch(rbd_dev);
 		rbd_dev->watch_state = RBD_WATCH_STATE_ERROR;
 
-		queue_delayed_work(rbd_dev->task_wq, &rbd_dev->watch_dwork, 0);
+		if (!test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+			queue_delayed_work(rbd_dev->task_wq,
+					   &rbd_dev->watch_dwork, 0);
 	}
 	mutex_unlock(&rbd_dev->watch_mutex);
 }
@@ -4515,7 +4557,7 @@ static int __rbd_register_watch(struct rbd_device *rbd_dev)
 
 	handle = ceph_osdc_watch(osdc, &rbd_dev->header_oid,
 				 &rbd_dev->header_oloc, rbd_watch_cb,
-				 rbd_watch_errcb, rbd_dev);
+				 rbd_watch_errcb, rbd_dev, rbd_dev->abort_ctx);
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
 
@@ -4534,9 +4576,13 @@ static void __rbd_unregister_watch(struct rbd_device *rbd_dev)
 	rbd_assert(rbd_dev->watch_handle);
 	dout("%s rbd_dev %p\n", __func__, rbd_dev);
 
-	ret = ceph_osdc_unwatch(osdc, rbd_dev->watch_handle);
-	if (ret)
-		rbd_warn(rbd_dev, "failed to unwatch: %d", ret);
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)) {
+		ceph_osdc_cancel_watch(osdc, rbd_dev->watch_handle);
+	} else {
+		ret = ceph_osdc_unwatch(osdc, rbd_dev->watch_handle);
+		if (ret)
+			rbd_warn(rbd_dev, "failed to unwatch: %d", ret);
+	}
 
 	rbd_dev->watch_handle = NULL;
 }
@@ -4572,7 +4618,7 @@ static void rbd_unregister_watch(struct rbd_device *rbd_dev)
 	mutex_unlock(&rbd_dev->watch_mutex);
 
 	cancel_delayed_work_sync(&rbd_dev->watch_dwork);
-	ceph_osdc_flush_notifies(&rbd_dev->rbd_client->client->osdc);
+	ceph_osdc_wait_notifies_ctx(rbd_dev->abort_ctx);
 }
 
 /*
@@ -4591,7 +4637,7 @@ static void rbd_reacquire_lock(struct rbd_device *rbd_dev)
 	ret = ceph_cls_set_cookie(osdc, &rbd_dev->header_oid,
 				  &rbd_dev->header_oloc, RBD_LOCK_NAME,
 				  CEPH_CLS_LOCK_EXCLUSIVE, rbd_dev->lock_cookie,
-				  RBD_LOCK_TAG, cookie);
+				  RBD_LOCK_TAG, cookie, rbd_dev->abort_ctx);
 	if (ret) {
 		if (ret != -EOPNOTSUPP)
 			rbd_warn(rbd_dev, "failed to update lock cookie: %d",
@@ -4606,7 +4652,9 @@ static void rbd_reacquire_lock(struct rbd_device *rbd_dev)
 		 * a manual release and queue an acquire.
 		 */
 		__rbd_release_lock(rbd_dev);
-		queue_delayed_work(rbd_dev->task_wq, &rbd_dev->lock_dwork, 0);
+		if (!test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))
+			queue_delayed_work(rbd_dev->task_wq,
+					   &rbd_dev->lock_dwork, 0);
 	} else {
 		__rbd_lock(rbd_dev, cookie);
 		wake_lock_waiters(rbd_dev, 0);
@@ -4630,7 +4678,8 @@ static void rbd_reregister_watch(struct work_struct *work)
 	ret = __rbd_register_watch(rbd_dev);
 	if (ret) {
 		rbd_warn(rbd_dev, "failed to reregister watch: %d", ret);
-		if (ret != -EBLOCKLISTED && ret != -ENOENT) {
+		if (ret != -EBLOCKLISTED && ret != -ENOENT &&
+		    !test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)) {
 			queue_delayed_work(rbd_dev->task_wq,
 					   &rbd_dev->watch_dwork,
 					   RBD_RETRY_DELAY);
@@ -4704,7 +4753,7 @@ static int rbd_obj_method_sync(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_call(osdc, oid, oloc, RBD_DRV_NAME, method_name,
 			     CEPH_OSD_FLAG_READ, req_page, outbound_size,
-			     &reply_page, &inbound_size);
+			     &reply_page, &inbound_size, rbd_dev->abort_ctx);
 	if (!ret) {
 		memcpy(inbound, page_address(reply_page), inbound_size);
 		ret = inbound_size;
@@ -4736,6 +4785,11 @@ static void rbd_queue_workfn(struct work_struct *work)
 
 	blk_mq_start_request(rq);
 
+	if (unlikely(test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags))) {
+		result = -EIO;
+		goto err_img_request;
+	}
+
 	down_read(&rbd_dev->header_rwsem);
 	rbd_img_capture_header(img_request);
 	up_read(&rbd_dev->header_rwsem);
@@ -4769,6 +4823,9 @@ static blk_status_t rbd_queue_rq(struct blk_mq_hw_ctx *hctx,
 	struct rbd_img_request *img_req = blk_mq_rq_to_pdu(bd->rq);
 	enum obj_operation_type op_type;
 
+	if (unlikely(test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)))
+		return BLK_STS_IOERR;
+
 	switch (req_op(bd->rq)) {
 	case REQ_OP_DISCARD:
 		op_type = OBJ_OP_DISCARD;
@@ -4826,6 +4883,7 @@ static int rbd_obj_read_sync(struct rbd_device *rbd_dev,
 	if (!req)
 		return -ENOMEM;
 
+	req->r_abort_ctx = ceph_abort_ctx_get(rbd_dev->abort_ctx);
 	ceph_oid_copy(&req->r_base_oid, oid);
 	ceph_oloc_copy(&req->r_base_oloc, oloc);
 	req->r_flags = CEPH_OSD_FLAG_READ;
@@ -5303,6 +5361,7 @@ static void rbd_dev_free(struct rbd_device *rbd_dev)
 	ceph_oloc_destroy(&rbd_dev->header_oloc);
 	kfree(rbd_dev->config_info);
 
+	ceph_abort_ctx_put(rbd_dev->abort_ctx);
 	rbd_put_client(rbd_dev->rbd_client);
 	rbd_spec_put(rbd_dev->spec);
 	kfree(rbd_dev->opts);
@@ -5367,6 +5426,7 @@ static struct rbd_device *__rbd_dev_create(struct rbd_spec *spec)
 	INIT_LIST_HEAD(&rbd_dev->running_list);
 	init_completion(&rbd_dev->acquire_wait);
 	init_completion(&rbd_dev->quiescing_wait);
+	init_completion(&rbd_dev->remove_done);
 
 	spin_lock_init(&rbd_dev->object_map_lock);
 
@@ -5391,6 +5451,10 @@ static struct rbd_device *rbd_dev_create(struct rbd_client *rbdc,
 	if (!rbd_dev)
 		return NULL;
 
+	rbd_dev->abort_ctx = ceph_abort_ctx_alloc(GFP_KERNEL);
+	if (!rbd_dev->abort_ctx)
+		goto fail_rbd_dev;
+
 	/* get an id and fill in device name */
 	rbd_dev->dev_id = ida_alloc_max(&rbd_dev_id_ida,
 					minor_to_rbd_dev_id(1 << MINORBITS) - 1,
@@ -5639,7 +5703,8 @@ static int __get_parent_info(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "parent_get", CEPH_OSD_FLAG_READ,
-			     req_page, sizeof(u64), &reply_page, &reply_len);
+			     req_page, sizeof(u64), &reply_page, &reply_len,
+			     rbd_dev->abort_ctx);
 	if (ret)
 		return ret == -EOPNOTSUPP ? 1 : ret;
 
@@ -5651,7 +5716,8 @@ static int __get_parent_info(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "parent_overlap_get", CEPH_OSD_FLAG_READ,
-			     req_page, sizeof(u64), &reply_page, &reply_len);
+			     req_page, sizeof(u64), &reply_page, &reply_len,
+			     rbd_dev->abort_ctx);
 	if (ret)
 		return ret;
 
@@ -5685,7 +5751,8 @@ static int __get_parent_info_legacy(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "get_parent", CEPH_OSD_FLAG_READ,
-			     req_page, sizeof(u64), &reply_page, &reply_len);
+			     req_page, sizeof(u64), &reply_page, &reply_len,
+			     rbd_dev->abort_ctx);
 	if (ret)
 		return ret;
 
@@ -6537,8 +6604,13 @@ static void rbd_dev_image_unlock(struct rbd_device *rbd_dev)
 		__rbd_release_lock(rbd_dev);
 	up_write(&rbd_dev->lock_rwsem);
 
-	flush_work(&rbd_dev->acquired_lock_work);
-	flush_work(&rbd_dev->released_lock_work);
+	if (test_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags)) {
+		cancel_work_sync(&rbd_dev->acquired_lock_work);
+		cancel_work_sync(&rbd_dev->released_lock_work);
+	} else {
+		flush_work(&rbd_dev->acquired_lock_work);
+		flush_work(&rbd_dev->released_lock_work);
+	}
 }
 
 /*
@@ -6742,9 +6814,11 @@ static int rbd_dev_probe_parent(struct rbd_device *rbd_dev, int depth)
 
 	/*
 	 * Images related by parent/child relationships always share
-	 * rbd_client and spec/parent_spec, so bump their refcounts.
+	 * rbd_client, abort_ctx, and spec/parent_spec, so bump their
+	 * refcounts.
 	 */
 	parent->rbd_client = __rbd_get_client(rbd_dev->rbd_client);
+	parent->abort_ctx = ceph_abort_ctx_get(rbd_dev->abort_ctx);
 	parent->spec = rbd_spec_get(rbd_dev->parent_spec);
 
 	__set_bit(RBD_DEV_FLAG_READONLY, &parent->flags);
@@ -7224,12 +7298,44 @@ static void rbd_dev_remove_parent(struct rbd_device *rbd_dev)
 	}
 }
 
+static void rbd_dev_abort(struct rbd_device *rbd_dev)
+{
+	struct ceph_client *client = rbd_dev->rbd_client->client;
+
+	dout("%s rbd_dev %p\n", __func__, rbd_dev);
+
+	set_bit(RBD_DEV_FLAG_ABORTING, &rbd_dev->flags);
+	/* Order RBD_DEV_FLAG_ABORTING before aborting requests and waiters */
+	smp_mb__after_atomic();
+
+	/*
+	 * Abort all in-flight and future OSD, linger, and MON requests
+	 * bound to this device (and its parent chain, which shares the
+	 * same abort_ctx).  This must happen before acquiring lock_rwsem
+	 * so any worker holding lock_rwsem or watch_mutex unblocks first.
+	 */
+	ceph_osdc_abort_ctx(&client->osdc, rbd_dev->abort_ctx, -EIO);
+	ceph_monc_abort_ctx(&client->monc, rbd_dev->abort_ctx, -EIO);
+
+	/*
+	 * Fail any requests currently waiting to acquire the exclusive lock.
+	 */
+	if ((rbd_dev->header.features & RBD_FEATURE_EXCLUSIVE_LOCK) &&
+	    !rbd_is_ro(rbd_dev)) {
+		down_write(&rbd_dev->lock_rwsem);
+		wake_lock_waiters(rbd_dev, -EIO);
+		up_write(&rbd_dev->lock_rwsem);
+	}
+}
+
 static ssize_t do_rbd_remove(const char *buf, size_t count)
 {
 	struct rbd_device *rbd_dev = NULL;
 	int dev_id;
-	char opt_buf[6];
+	char opt_buf[16];
 	bool force = false;
+	bool full_force = false;
+	bool already_removing = false;
 	int ret;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -7237,14 +7343,16 @@ static ssize_t do_rbd_remove(const char *buf, size_t count)
 
 	dev_id = -1;
 	opt_buf[0] = '\0';
-	sscanf(buf, "%d %5s", &dev_id, opt_buf);
-	if (dev_id < 0) {
+	if (sscanf(buf, "%d %15s", &dev_id, opt_buf) < 1 || dev_id < 0) {
 		pr_err("dev_id out of range\n");
 		return -EINVAL;
 	}
 	if (opt_buf[0] != '\0') {
 		if (!strcmp(opt_buf, "force")) {
 			force = true;
+		} else if (!strcmp(opt_buf, "full-force")) {
+			force = true;
+			full_force = true;
 		} else {
 			pr_err("bad remove option at '%s'\n", opt_buf);
 			return -EINVAL;
@@ -7261,37 +7369,48 @@ static ssize_t do_rbd_remove(const char *buf, size_t count)
 	}
 	if (!ret) {
 		spin_lock_irq(&rbd_dev->lock);
-		if (rbd_dev->open_count && !force)
+		if (rbd_dev->open_count && !force) {
 			ret = -EBUSY;
-		else if (test_and_set_bit(RBD_DEV_FLAG_REMOVING,
-					  &rbd_dev->flags))
-			ret = -EINPROGRESS;
+		} else if (test_and_set_bit(RBD_DEV_FLAG_REMOVING,
+					    &rbd_dev->flags)) {
+			if (full_force) {
+				get_device(&rbd_dev->dev);
+				already_removing = true;
+			} else {
+				ret = -EINPROGRESS;
+			}
+		}
 		spin_unlock_irq(&rbd_dev->lock);
 	}
 	spin_unlock(&rbd_dev_list_lock);
 	if (ret)
 		return ret;
 
-	if (force) {
-		/*
-		 * Prevent new IO from being queued and wait for existing
-		 * IO to complete/fail.
-		 */
-		unsigned int memflags = blk_mq_freeze_queue(rbd_dev->disk->queue);
+	if (already_removing) {
+		rbd_dev_abort(rbd_dev);
+		wait_for_completion(&rbd_dev->remove_done);
+		put_device(&rbd_dev->dev);
+		return count;
+	}
 
+	if (full_force)
+		rbd_dev_abort(rbd_dev);
+
+	if (force)
 		blk_mark_disk_dead(rbd_dev->disk);
-		blk_mq_unfreeze_queue(rbd_dev->disk->queue, memflags);
-	}
 
 	del_gendisk(rbd_dev->disk);
-	spin_lock(&rbd_dev_list_lock);
-	list_del_init(&rbd_dev->node);
-	spin_unlock(&rbd_dev_list_lock);
 	device_del(&rbd_dev->dev);
 
 	rbd_dev_image_unlock(rbd_dev);
 	rbd_dev_device_release(rbd_dev);
 	rbd_dev_image_release(rbd_dev);
+
+	spin_lock(&rbd_dev_list_lock);
+	list_del_init(&rbd_dev->node);
+	spin_unlock(&rbd_dev_list_lock);
+	complete_all(&rbd_dev->remove_done);
+
 	rbd_dev_destroy(rbd_dev);
 	return count;
 }
diff --git a/include/linux/ceph/cls_lock_client.h b/include/linux/ceph/cls_lock_client.h
index 17bc7584d1fe..2612d893b1c7 100644
--- a/include/linux/ceph/cls_lock_client.h
+++ b/include/linux/ceph/cls_lock_client.h
@@ -28,21 +28,25 @@ int ceph_cls_lock(struct ceph_osd_client *osdc,
 		  struct ceph_object_id *oid,
 		  struct ceph_object_locator *oloc,
 		  char *lock_name, u8 type, char *cookie,
-		  char *tag, char *desc, u8 flags);
+		  char *tag, char *desc, u8 flags,
+		  struct ceph_abort_ctx *abort_ctx);
 int ceph_cls_unlock(struct ceph_osd_client *osdc,
 		    struct ceph_object_id *oid,
 		    struct ceph_object_locator *oloc,
-		    char *lock_name, char *cookie);
+		    char *lock_name, char *cookie,
+		    struct ceph_abort_ctx *abort_ctx);
 int ceph_cls_break_lock(struct ceph_osd_client *osdc,
 			struct ceph_object_id *oid,
 			struct ceph_object_locator *oloc,
 			char *lock_name, char *cookie,
-			struct ceph_entity_name *locker);
+			struct ceph_entity_name *locker,
+			struct ceph_abort_ctx *abort_ctx);
 int ceph_cls_set_cookie(struct ceph_osd_client *osdc,
 			struct ceph_object_id *oid,
 			struct ceph_object_locator *oloc,
 			char *lock_name, u8 type, char *old_cookie,
-			char *tag, char *new_cookie);
+			char *tag, char *new_cookie,
+			struct ceph_abort_ctx *abort_ctx);
 
 void ceph_free_lockers(struct ceph_locker *lockers, u32 num_lockers);
 
@@ -50,7 +54,8 @@ int ceph_cls_lock_info(struct ceph_osd_client *osdc,
 		       struct ceph_object_id *oid,
 		       struct ceph_object_locator *oloc,
 		       char *lock_name, u8 *type, char **tag,
-		       struct ceph_locker **lockers, u32 *num_lockers);
+		       struct ceph_locker **lockers, u32 *num_lockers,
+		       struct ceph_abort_ctx *abort_ctx);
 
 int ceph_cls_assert_locked(struct ceph_osd_request *req, int which,
 			   char *lock_name, u8 type, char *cookie, char *tag);
diff --git a/include/linux/ceph/libceph.h b/include/linux/ceph/libceph.h
index 14feae091222..b7a65370aab8 100644
--- a/include/linux/ceph/libceph.h
+++ b/include/linux/ceph/libceph.h
@@ -312,6 +312,9 @@ extern int __ceph_open_session(struct ceph_client *client);
 extern int ceph_open_session(struct ceph_client *client);
 int ceph_wait_for_latest_osdmap(struct ceph_client *client,
 				unsigned long timeout);
+int ceph_wait_for_latest_osdmap_abortable(struct ceph_client *client,
+					  unsigned long timeout,
+					  struct ceph_abort_ctx *abort_ctx);
 
 /* pagevec.c */
 extern void ceph_release_page_vector(struct page **pages, int num_pages);
diff --git a/include/linux/ceph/mon_client.h b/include/linux/ceph/mon_client.h
index 98a745f6d9ab..eecff5616b30 100644
--- a/include/linux/ceph/mon_client.h
+++ b/include/linux/ceph/mon_client.h
@@ -62,6 +62,7 @@ struct ceph_mon_generic_request {
 
 	struct ceph_msg *request;  /* original request */
 	struct ceph_msg *reply;    /* and reply */
+	struct ceph_abort_ctx *abort_ctx;
 
 	union {
 		struct ceph_statfs *st;
@@ -135,17 +136,28 @@ void ceph_monc_renew_subs(struct ceph_mon_client *monc);
 
 extern int ceph_monc_wait_osdmap(struct ceph_mon_client *monc, u32 epoch,
 				 unsigned long timeout);
+int ceph_monc_wait_osdmap_abortable(struct ceph_mon_client *monc, u32 epoch,
+				    unsigned long timeout,
+				    struct ceph_abort_ctx *abort_ctx);
 
 int ceph_monc_do_statfs(struct ceph_mon_client *monc, u64 data_pool,
 			struct ceph_statfs *buf);
 
 int ceph_monc_get_version(struct ceph_mon_client *monc, const char *what,
 			  u64 *newest);
+int ceph_monc_get_version_abortable(struct ceph_mon_client *monc,
+				    const char *what, u64 *newest,
+				    struct ceph_abort_ctx *abort_ctx);
 int ceph_monc_get_version_async(struct ceph_mon_client *monc, const char *what,
 				ceph_monc_callback_t cb, u64 private_data);
 
 int ceph_monc_blocklist_add(struct ceph_mon_client *monc,
 			    struct ceph_entity_addr *client_addr);
+int ceph_monc_blocklist_add_abortable(struct ceph_mon_client *monc,
+				      struct ceph_entity_addr *client_addr,
+				      struct ceph_abort_ctx *abort_ctx);
+void ceph_monc_abort_ctx(struct ceph_mon_client *monc,
+			 struct ceph_abort_ctx *ctx, int err);
 
 extern int ceph_monc_open_session(struct ceph_mon_client *monc);
 
diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index ba4618ac38b0..0848538d37a8 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -264,6 +264,7 @@ struct ceph_osd_request {
 	struct inode *r_inode;         	      /* for use by callbacks */
 	struct list_head r_private_item;      /* ditto */
 	void *r_priv;			      /* ditto */
+	struct ceph_abort_ctx *r_abort_ctx;   /* per-owner abort context */
 
 	/* set by submitter */
 	u64 r_snapid;                         /* for reads, CEPH_NOSNAP o/w */
@@ -310,6 +311,7 @@ typedef void (*rados_watcherrcb_t)(void *arg, u64 cookie, int err);
 
 struct ceph_osd_linger_request {
 	struct ceph_osd_client *osdc;
+	struct ceph_abort_ctx *abort_ctx;
 	u64 linger_id;
 	bool committed;
 	bool is_watch;                  /* watch or notify */
@@ -453,6 +455,9 @@ extern void ceph_osdc_handle_map(struct ceph_osd_client *osdc,
 void ceph_osdc_update_epoch_barrier(struct ceph_osd_client *osdc, u32 eb);
 void ceph_osdc_abort_requests(struct ceph_osd_client *osdc, int err);
 void ceph_osdc_clear_abort_err(struct ceph_osd_client *osdc);
+void ceph_osdc_abort_ctx(struct ceph_osd_client *osdc,
+			 struct ceph_abort_ctx *ctx, int err);
+void ceph_osdc_wait_notifies_ctx(struct ceph_abort_ctx *ctx);
 
 #define osd_req_op_data(oreq, whch, typ, fld)				\
 ({									\
@@ -592,7 +597,8 @@ int ceph_osdc_call(struct ceph_osd_client *osdc,
 		   const char *class, const char *method,
 		   unsigned int flags,
 		   struct page *req_page, size_t req_len,
-		   struct page **resp_pages, size_t *resp_len);
+		   struct page **resp_pages, size_t *resp_len,
+		   struct ceph_abort_ctx *abort_ctx);
 
 /* watch/notify */
 struct ceph_osd_linger_request *
@@ -601,9 +607,12 @@ ceph_osdc_watch(struct ceph_osd_client *osdc,
 		struct ceph_object_locator *oloc,
 		rados_watchcb2_t wcb,
 		rados_watcherrcb_t errcb,
-		void *data);
+		void *data,
+		struct ceph_abort_ctx *abort_ctx);
 int ceph_osdc_unwatch(struct ceph_osd_client *osdc,
 		      struct ceph_osd_linger_request *lreq);
+void ceph_osdc_cancel_watch(struct ceph_osd_client *osdc,
+			    struct ceph_osd_linger_request *lreq);
 
 int ceph_osdc_notify_ack(struct ceph_osd_client *osdc,
 			 struct ceph_object_id *oid,
@@ -611,7 +620,8 @@ int ceph_osdc_notify_ack(struct ceph_osd_client *osdc,
 			 u64 notify_id,
 			 u64 cookie,
 			 void *payload,
-			 u32 payload_len);
+			 u32 payload_len,
+			 struct ceph_abort_ctx *abort_ctx);
 int ceph_osdc_notify(struct ceph_osd_client *osdc,
 		     struct ceph_object_id *oid,
 		     struct ceph_object_locator *oloc,
@@ -619,12 +629,14 @@ int ceph_osdc_notify(struct ceph_osd_client *osdc,
 		     u32 payload_len,
 		     u32 timeout,
 		     struct page ***preply_pages,
-		     size_t *preply_len);
+		     size_t *preply_len,
+		     struct ceph_abort_ctx *abort_ctx);
 int ceph_osdc_list_watchers(struct ceph_osd_client *osdc,
 			    struct ceph_object_id *oid,
 			    struct ceph_object_locator *oloc,
 			    struct ceph_watch_item **watchers,
-			    u32 *num_watchers);
+			    u32 *num_watchers,
+			    struct ceph_abort_ctx *abort_ctx);
 
 /* Find offset into the buffer of the end of the extent map */
 static inline u64 ceph_sparse_ext_map_end(struct ceph_osd_req_op *op)
diff --git a/include/linux/ceph/types.h b/include/linux/ceph/types.h
index bd3d532902d7..082fb1c38072 100644
--- a/include/linux/ceph/types.h
+++ b/include/linux/ceph/types.h
@@ -3,7 +3,9 @@
 #define _FS_CEPH_TYPES_H
 
 /* needed before including ceph_fs.h */
+#include <linux/atomic.h>
 #include <linux/in.h>
+#include <linux/kref.h>
 #include <linux/types.h>
 #include <linux/fcntl.h>
 #include <linux/string.h>
@@ -27,5 +29,19 @@ struct ceph_cap_reservation {
 	int used;
 };
 
+/*
+ * Per-owner abort context allowing selective abortion of in-flight OSD,
+ * linger, and MON requests on a shared ceph_client without affecting
+ * other users (e.g., other rbd devices sharing the same rbd_client).
+ */
+struct ceph_abort_ctx {
+	struct kref kref;
+	int abort_err;
+	atomic_t active_notifies;
+};
+
+struct ceph_abort_ctx *ceph_abort_ctx_alloc(gfp_t gfp);
+struct ceph_abort_ctx *ceph_abort_ctx_get(struct ceph_abort_ctx *ctx);
+void ceph_abort_ctx_put(struct ceph_abort_ctx *ctx);
 
 #endif
diff --git a/net/ceph/ceph_common.c b/net/ceph/ceph_common.c
index 67e88f30409d..aa1b4d221e48 100644
--- a/net/ceph/ceph_common.c
+++ b/net/ceph/ceph_common.c
@@ -859,13 +859,52 @@ int ceph_open_session(struct ceph_client *client)
 }
 EXPORT_SYMBOL(ceph_open_session);
 
-int ceph_wait_for_latest_osdmap(struct ceph_client *client,
-				unsigned long timeout)
+static void ceph_abort_ctx_release(struct kref *kref)
+{
+	struct ceph_abort_ctx *ctx =
+		container_of(kref, struct ceph_abort_ctx, kref);
+
+	kfree(ctx);
+}
+
+struct ceph_abort_ctx *ceph_abort_ctx_alloc(gfp_t gfp)
+{
+	struct ceph_abort_ctx *ctx;
+
+	ctx = kzalloc_obj(*ctx, gfp);
+	if (!ctx)
+		return NULL;
+
+	kref_init(&ctx->kref);
+	atomic_set(&ctx->active_notifies, 0);
+	return ctx;
+}
+EXPORT_SYMBOL(ceph_abort_ctx_alloc);
+
+struct ceph_abort_ctx *ceph_abort_ctx_get(struct ceph_abort_ctx *ctx)
+{
+	if (ctx)
+		kref_get(&ctx->kref);
+	return ctx;
+}
+EXPORT_SYMBOL(ceph_abort_ctx_get);
+
+void ceph_abort_ctx_put(struct ceph_abort_ctx *ctx)
+{
+	if (ctx)
+		kref_put(&ctx->kref, ceph_abort_ctx_release);
+}
+EXPORT_SYMBOL(ceph_abort_ctx_put);
+
+int ceph_wait_for_latest_osdmap_abortable(struct ceph_client *client,
+					  unsigned long timeout,
+					  struct ceph_abort_ctx *abort_ctx)
 {
 	u64 newest_epoch;
 	int ret;
 
-	ret = ceph_monc_get_version(&client->monc, "osdmap", &newest_epoch);
+	ret = ceph_monc_get_version_abortable(&client->monc, "osdmap",
+					      &newest_epoch, abort_ctx);
 	if (ret)
 		return ret;
 
@@ -873,7 +912,15 @@ int ceph_wait_for_latest_osdmap(struct ceph_client *client,
 		return 0;
 
 	ceph_osdc_maybe_request_map(&client->osdc);
-	return ceph_monc_wait_osdmap(&client->monc, newest_epoch, timeout);
+	return ceph_monc_wait_osdmap_abortable(&client->monc, newest_epoch,
+					       timeout, abort_ctx);
+}
+EXPORT_SYMBOL(ceph_wait_for_latest_osdmap_abortable);
+
+int ceph_wait_for_latest_osdmap(struct ceph_client *client,
+				unsigned long timeout)
+{
+	return ceph_wait_for_latest_osdmap_abortable(client, timeout, NULL);
 }
 EXPORT_SYMBOL(ceph_wait_for_latest_osdmap);
 
diff --git a/net/ceph/cls_lock_client.c b/net/ceph/cls_lock_client.c
index 2c8fefc1a721..d321da1cd524 100644
--- a/net/ceph/cls_lock_client.c
+++ b/net/ceph/cls_lock_client.c
@@ -19,6 +19,7 @@
  * @tag: user-defined tag
  * @desc: user-defined lock description
  * @flags: lock flags
+ * @abort_ctx: optional per-owner abort context
  *
  * All operations on the same lock should use the same tag.
  */
@@ -26,7 +27,8 @@ int ceph_cls_lock(struct ceph_osd_client *osdc,
 		  struct ceph_object_id *oid,
 		  struct ceph_object_locator *oloc,
 		  char *lock_name, u8 type, char *cookie,
-		  char *tag, char *desc, u8 flags)
+		  char *tag, char *desc, u8 flags,
+		  struct ceph_abort_ctx *abort_ctx)
 {
 	int lock_op_buf_size;
 	int name_len = strlen(lock_name);
@@ -74,7 +76,7 @@ int ceph_cls_lock(struct ceph_osd_client *osdc,
 	     __func__, lock_name, type, cookie, tag, desc, flags);
 	ret = ceph_osdc_call(osdc, oid, oloc, "lock", "lock",
 			     CEPH_OSD_FLAG_WRITE, lock_op_page,
-			     lock_op_buf_size, NULL, NULL);
+			     lock_op_buf_size, NULL, NULL, abort_ctx);
 
 	dout("%s: status %d\n", __func__, ret);
 	__free_page(lock_op_page);
@@ -89,11 +91,13 @@ EXPORT_SYMBOL(ceph_cls_lock);
  * @oloc: object to lock
  * @lock_name: the name of the lock
  * @cookie: user-defined identifier for this instance of the lock
+ * @abort_ctx: optional per-owner abort context
  */
 int ceph_cls_unlock(struct ceph_osd_client *osdc,
 		    struct ceph_object_id *oid,
 		    struct ceph_object_locator *oloc,
-		    char *lock_name, char *cookie)
+		    char *lock_name, char *cookie,
+		    struct ceph_abort_ctx *abort_ctx)
 {
 	int unlock_op_buf_size;
 	int name_len = strlen(lock_name);
@@ -124,7 +128,7 @@ int ceph_cls_unlock(struct ceph_osd_client *osdc,
 	dout("%s lock_name %s cookie %s\n", __func__, lock_name, cookie);
 	ret = ceph_osdc_call(osdc, oid, oloc, "lock", "unlock",
 			     CEPH_OSD_FLAG_WRITE, unlock_op_page,
-			     unlock_op_buf_size, NULL, NULL);
+			     unlock_op_buf_size, NULL, NULL, abort_ctx);
 
 	dout("%s: status %d\n", __func__, ret);
 	__free_page(unlock_op_page);
@@ -140,12 +144,14 @@ EXPORT_SYMBOL(ceph_cls_unlock);
  * @lock_name: the name of the lock
  * @cookie: user-defined identifier for this instance of the lock
  * @locker: current lock owner
+ * @abort_ctx: optional per-owner abort context
  */
 int ceph_cls_break_lock(struct ceph_osd_client *osdc,
 			struct ceph_object_id *oid,
 			struct ceph_object_locator *oloc,
 			char *lock_name, char *cookie,
-			struct ceph_entity_name *locker)
+			struct ceph_entity_name *locker,
+			struct ceph_abort_ctx *abort_ctx)
 {
 	int break_op_buf_size;
 	int name_len = strlen(lock_name);
@@ -179,7 +185,7 @@ int ceph_cls_break_lock(struct ceph_osd_client *osdc,
 	     cookie, ENTITY_NAME(*locker));
 	ret = ceph_osdc_call(osdc, oid, oloc, "lock", "break_lock",
 			     CEPH_OSD_FLAG_WRITE, break_op_page,
-			     break_op_buf_size, NULL, NULL);
+			     break_op_buf_size, NULL, NULL, abort_ctx);
 
 	dout("%s: status %d\n", __func__, ret);
 	__free_page(break_op_page);
@@ -191,7 +197,8 @@ int ceph_cls_set_cookie(struct ceph_osd_client *osdc,
 			struct ceph_object_id *oid,
 			struct ceph_object_locator *oloc,
 			char *lock_name, u8 type, char *old_cookie,
-			char *tag, char *new_cookie)
+			char *tag, char *new_cookie,
+			struct ceph_abort_ctx *abort_ctx)
 {
 	int cookie_op_buf_size;
 	int name_len = strlen(lock_name);
@@ -230,7 +237,7 @@ int ceph_cls_set_cookie(struct ceph_osd_client *osdc,
 	     __func__, lock_name, type, old_cookie, tag, new_cookie);
 	ret = ceph_osdc_call(osdc, oid, oloc, "lock", "set_cookie",
 			     CEPH_OSD_FLAG_WRITE, cookie_op_page,
-			     cookie_op_buf_size, NULL, NULL);
+			     cookie_op_buf_size, NULL, NULL, abort_ctx);
 
 	dout("%s: status %d\n", __func__, ret);
 	__free_page(cookie_op_page);
@@ -344,7 +351,8 @@ int ceph_cls_lock_info(struct ceph_osd_client *osdc,
 		       struct ceph_object_id *oid,
 		       struct ceph_object_locator *oloc,
 		       char *lock_name, u8 *type, char **tag,
-		       struct ceph_locker **lockers, u32 *num_lockers)
+		       struct ceph_locker **lockers, u32 *num_lockers,
+		       struct ceph_abort_ctx *abort_ctx)
 {
 	int get_info_op_buf_size;
 	int name_len = strlen(lock_name);
@@ -379,7 +387,8 @@ int ceph_cls_lock_info(struct ceph_osd_client *osdc,
 	dout("%s lock_name %s\n", __func__, lock_name);
 	ret = ceph_osdc_call(osdc, oid, oloc, "lock", "get_info",
 			     CEPH_OSD_FLAG_READ, get_info_op_page,
-			     get_info_op_buf_size, &reply_page, &reply_len);
+			     get_info_op_buf_size, &reply_page, &reply_len,
+			     abort_ctx);
 
 	dout("%s: status %d\n", __func__, ret);
 	if (ret >= 0) {
diff --git a/net/ceph/mon_client.c b/net/ceph/mon_client.c
index e7e20d90d7bc..242346c6d436 100644
--- a/net/ceph/mon_client.c
+++ b/net/ceph/mon_client.c
@@ -501,22 +501,29 @@ EXPORT_SYMBOL(ceph_monc_renew_subs);
  * @epoch: epoch to wait for
  * @timeout: in jiffies, 0 means "wait forever"
  */
-int ceph_monc_wait_osdmap(struct ceph_mon_client *monc, u32 epoch,
-			  unsigned long timeout)
+int ceph_monc_wait_osdmap_abortable(struct ceph_mon_client *monc, u32 epoch,
+				    unsigned long timeout,
+				    struct ceph_abort_ctx *abort_ctx)
 {
 	unsigned long started = jiffies;
 	long ret;
 
 	mutex_lock(&monc->mutex);
 	while (monc->subs[CEPH_SUB_OSDMAP].have < epoch) {
+		if (abort_ctx && READ_ONCE(abort_ctx->abort_err)) {
+			ret = READ_ONCE(abort_ctx->abort_err);
+			mutex_unlock(&monc->mutex);
+			return ret;
+		}
 		mutex_unlock(&monc->mutex);
 
 		if (timeout && time_after_eq(jiffies, started + timeout))
 			return -ETIMEDOUT;
 
 		ret = wait_event_interruptible_timeout(monc->client->auth_wq,
-				     monc->subs[CEPH_SUB_OSDMAP].have >= epoch,
-				     ceph_timeout_jiffies(timeout));
+			monc->subs[CEPH_SUB_OSDMAP].have >= epoch ||
+			(abort_ctx && READ_ONCE(abort_ctx->abort_err)),
+			ceph_timeout_jiffies(timeout));
 		if (ret < 0)
 			return ret;
 
@@ -526,6 +533,13 @@ int ceph_monc_wait_osdmap(struct ceph_mon_client *monc, u32 epoch,
 	mutex_unlock(&monc->mutex);
 	return 0;
 }
+EXPORT_SYMBOL(ceph_monc_wait_osdmap_abortable);
+
+int ceph_monc_wait_osdmap(struct ceph_mon_client *monc, u32 epoch,
+			  unsigned long timeout)
+{
+	return ceph_monc_wait_osdmap_abortable(monc, epoch, timeout, NULL);
+}
 EXPORT_SYMBOL(ceph_monc_wait_osdmap);
 
 /*
@@ -602,6 +616,7 @@ static void release_generic_request(struct kref *kref)
 		ceph_msg_put(req->reply);
 	if (req->request)
 		ceph_msg_put(req->request);
+	ceph_abort_ctx_put(req->abort_ctx);
 
 	kfree(req);
 }
@@ -911,9 +926,11 @@ static void handle_get_version_reply(struct ceph_mon_client *monc,
 
 static struct ceph_mon_generic_request *
 __ceph_monc_get_version(struct ceph_mon_client *monc, const char *what,
-			ceph_monc_callback_t cb, u64 private_data)
+			ceph_monc_callback_t cb, u64 private_data,
+			struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_mon_generic_request *req;
+	int err = -ENOMEM;
 
 	req = alloc_generic_request(monc, GFP_NOIO);
 	if (!req)
@@ -934,6 +951,12 @@ __ceph_monc_get_version(struct ceph_mon_client *monc, const char *what,
 	req->private_data = private_data;
 
 	mutex_lock(&monc->mutex);
+	if (abort_ctx && READ_ONCE(abort_ctx->abort_err)) {
+		err = READ_ONCE(abort_ctx->abort_err);
+		mutex_unlock(&monc->mutex);
+		goto err_put_req;
+	}
+	req->abort_ctx = ceph_abort_ctx_get(abort_ctx);
 	register_generic_request(req);
 	{
 		void *p = req->request->front.iov_base;
@@ -950,7 +973,7 @@ __ceph_monc_get_version(struct ceph_mon_client *monc, const char *what,
 
 err_put_req:
 	put_generic_request(req);
-	return ERR_PTR(-ENOMEM);
+	return ERR_PTR(err);
 }
 
 /*
@@ -958,13 +981,14 @@ __ceph_monc_get_version(struct ceph_mon_client *monc, const char *what,
  *
  * @what: one of "mdsmap", "osdmap" or "monmap"
  */
-int ceph_monc_get_version(struct ceph_mon_client *monc, const char *what,
-			  u64 *newest)
+int ceph_monc_get_version_abortable(struct ceph_mon_client *monc,
+				    const char *what, u64 *newest,
+				    struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_mon_generic_request *req;
 	int ret;
 
-	req = __ceph_monc_get_version(monc, what, NULL, 0);
+	req = __ceph_monc_get_version(monc, what, NULL, 0, abort_ctx);
 	if (IS_ERR(req))
 		return PTR_ERR(req);
 
@@ -975,6 +999,13 @@ int ceph_monc_get_version(struct ceph_mon_client *monc, const char *what,
 	put_generic_request(req);
 	return ret;
 }
+EXPORT_SYMBOL(ceph_monc_get_version_abortable);
+
+int ceph_monc_get_version(struct ceph_mon_client *monc, const char *what,
+			  u64 *newest)
+{
+	return ceph_monc_get_version_abortable(monc, what, newest, NULL);
+}
 EXPORT_SYMBOL(ceph_monc_get_version);
 
 /*
@@ -987,7 +1018,7 @@ int ceph_monc_get_version_async(struct ceph_mon_client *monc, const char *what,
 {
 	struct ceph_mon_generic_request *req;
 
-	req = __ceph_monc_get_version(monc, what, cb, private_data);
+	req = __ceph_monc_get_version(monc, what, cb, private_data, NULL);
 	if (IS_ERR(req))
 		return PTR_ERR(req);
 
@@ -1029,9 +1060,10 @@ static void handle_command_ack(struct ceph_mon_client *monc,
 	ceph_msg_dump(msg);
 }
 
-static __printf(2, 0)
-int do_mon_command_vargs(struct ceph_mon_client *monc, const char *fmt,
-			 va_list ap)
+static __printf(3, 0)
+int do_mon_command_vargs(struct ceph_mon_client *monc,
+			 struct ceph_abort_ctx *abort_ctx,
+			 const char *fmt, va_list ap)
 {
 	struct ceph_monmap *monmap;
 	struct ceph_mon_generic_request *req;
@@ -1053,6 +1085,12 @@ int do_mon_command_vargs(struct ceph_mon_client *monc, const char *fmt,
 		goto out;
 
 	mutex_lock(&monc->mutex);
+	if (abort_ctx && READ_ONCE(abort_ctx->abort_err)) {
+		ret = READ_ONCE(abort_ctx->abort_err);
+		mutex_unlock(&monc->mutex);
+		goto out;
+	}
+	req->abort_ctx = ceph_abort_ctx_get(abort_ctx);
 	register_generic_request(req);
 	h = req->request->front.iov_base;
 	h->monhdr.have_version = 0;
@@ -1080,41 +1118,40 @@ int do_mon_command_vargs(struct ceph_mon_client *monc, const char *fmt,
 	return ret;
 }
 
-static __printf(2, 3)
-int do_mon_command(struct ceph_mon_client *monc, const char *fmt, ...)
+static __printf(3, 4)
+int do_mon_command_abortable(struct ceph_mon_client *monc,
+			     struct ceph_abort_ctx *abort_ctx,
+			     const char *fmt, ...)
 {
 	va_list ap;
 	int ret;
 
 	va_start(ap, fmt);
-	ret = do_mon_command_vargs(monc, fmt, ap);
+	ret = do_mon_command_vargs(monc, abort_ctx, fmt, ap);
 	va_end(ap);
 	return ret;
 }
 
-int ceph_monc_blocklist_add(struct ceph_mon_client *monc,
-			    struct ceph_entity_addr *client_addr)
+int ceph_monc_blocklist_add_abortable(struct ceph_mon_client *monc,
+				      struct ceph_entity_addr *client_addr,
+				      struct ceph_abort_ctx *abort_ctx)
 {
 	int ret;
 
-	ret = do_mon_command(monc,
-			     "{ \"prefix\": \"osd blocklist\", \
-				\"blocklistop\": \"add\", \
-				\"addr\": \"%pISpc/%u\" }",
-			     &client_addr->in_addr,
-			     le32_to_cpu(client_addr->nonce));
+	ret = do_mon_command_abortable(monc, abort_ctx,
+				       "{ \"prefix\": \"osd blocklist\", \"blocklistop\": \"add\", \"addr\": \"%pISpc/%u\" }",
+				       &client_addr->in_addr,
+				       le32_to_cpu(client_addr->nonce));
 	if (ret == -EINVAL) {
 		/*
 		 * The monitor returns EINVAL on an unrecognized command.
 		 * Try the legacy command -- it is exactly the same except
 		 * for the name.
 		 */
-		ret = do_mon_command(monc,
-				     "{ \"prefix\": \"osd blacklist\", \
-					\"blacklistop\": \"add\", \
-					\"addr\": \"%pISpc/%u\" }",
-				     &client_addr->in_addr,
-				     le32_to_cpu(client_addr->nonce));
+		ret = do_mon_command_abortable(monc, abort_ctx,
+					       "{ \"prefix\": \"osd blacklist\", \"blacklistop\": \"add\", \"addr\": \"%pISpc/%u\" }",
+					       &client_addr->in_addr,
+					       le32_to_cpu(client_addr->nonce));
 	}
 	if (ret)
 		return ret;
@@ -1125,10 +1162,46 @@ int ceph_monc_blocklist_add(struct ceph_mon_client *monc,
 	 * new blocklist before processing any future requests from
 	 * this client.
 	 */
-	return ceph_wait_for_latest_osdmap(monc->client, 0);
+	return ceph_wait_for_latest_osdmap_abortable(monc->client, 0,
+						     abort_ctx);
+}
+EXPORT_SYMBOL(ceph_monc_blocklist_add_abortable);
+
+int ceph_monc_blocklist_add(struct ceph_mon_client *monc,
+			    struct ceph_entity_addr *client_addr)
+{
+	return ceph_monc_blocklist_add_abortable(monc, client_addr, NULL);
 }
 EXPORT_SYMBOL(ceph_monc_blocklist_add);
 
+void ceph_monc_abort_ctx(struct ceph_mon_client *monc,
+			 struct ceph_abort_ctx *ctx, int err)
+{
+	struct rb_node *p;
+
+	dout("%s monc %p ctx %p err %d\n", __func__, monc, ctx, err);
+	mutex_lock(&monc->mutex);
+	WRITE_ONCE(ctx->abort_err, err);
+	for (p = rb_first(&monc->generic_request_tree); p; ) {
+		struct ceph_mon_generic_request *req =
+			rb_entry(p, struct ceph_mon_generic_request, node);
+
+		p = rb_next(p); /* __finish_generic_request() erases p */
+		if (req->abort_ctx != ctx)
+			continue;
+
+		req->result = err;
+		__finish_generic_request(req);
+		WARN_ON(req->complete_cb);
+		complete_all(&req->completion);
+		put_generic_request(req);
+	}
+	mutex_unlock(&monc->mutex);
+
+	wake_up_all(&monc->client->auth_wq);
+}
+EXPORT_SYMBOL(ceph_monc_abort_ctx);
+
 /*
  * Resend pending generic requests.
  */
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 22a793a4bdc8..3a88ce7c33c0 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -10,6 +10,7 @@
 #include <linux/pagemap.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
+#include <linux/wait_bit.h>
 #ifdef CONFIG_BLOCK
 #include <linux/bio.h>
 #endif
@@ -502,6 +503,7 @@ static void ceph_osdc_release_request(struct kref *kref)
 
 	target_destroy(&req->r_t);
 	ceph_put_snap_context(req->r_snapc);
+	ceph_abort_ctx_put(req->r_abort_ctx);
 
 	if (req->r_mempool)
 		mempool_free(req, req->r_osdc->req_mempool);
@@ -2408,6 +2410,11 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 	if (osdc->abort_err) {
 		dout("req %p abort_err %d\n", req, osdc->abort_err);
 		err = osdc->abort_err;
+	} else if (req->r_abort_ctx &&
+		   READ_ONCE(req->r_abort_ctx->abort_err)) {
+		err = READ_ONCE(req->r_abort_ctx->abort_err);
+		dout("req %p ctx %p abort_err %d\n", req, req->r_abort_ctx,
+		     err);
 	} else if (osdc->osdmap->epoch < osdc->epoch_barrier) {
 		dout("req %p epoch %u barrier %u\n", req, osdc->osdmap->epoch,
 		     osdc->epoch_barrier);
@@ -2787,6 +2794,7 @@ static void linger_release(struct kref *kref)
 		ceph_release_page_vector(lreq->notify_id_pages, 1);
 
 	target_destroy(&lreq->t);
+	ceph_abort_ctx_put(lreq->abort_ctx);
 	kfree(lreq);
 }
 
@@ -2882,18 +2890,6 @@ static bool __linger_registered(struct ceph_osd_linger_request *lreq)
 	return !RB_EMPTY_NODE(&lreq->osdc_node);
 }
 
-static bool linger_registered(struct ceph_osd_linger_request *lreq)
-{
-	struct ceph_osd_client *osdc = lreq->osdc;
-	bool registered;
-
-	down_read(&osdc->lock);
-	registered = __linger_registered(lreq);
-	up_read(&osdc->lock);
-
-	return registered;
-}
-
 static void linger_register(struct ceph_osd_linger_request *lreq)
 {
 	struct ceph_osd_client *osdc = lreq->osdc;
@@ -2987,13 +2983,46 @@ static void lwork_queue(struct linger_work *lwork)
 	queue_work(osdc->notify_wq, &lwork->work);
 }
 
+static bool linger_begin_notify(struct ceph_osd_linger_request *lreq,
+				struct ceph_abort_ctx **pctx)
+{
+	struct ceph_osd_client *osdc = lreq->osdc;
+	struct ceph_abort_ctx *ctx = NULL;
+	bool active = false;
+
+	down_read(&osdc->lock);
+	if (__linger_registered(lreq) &&
+	    !(lreq->abort_ctx && READ_ONCE(lreq->abort_ctx->abort_err))) {
+		active = true;
+		if (lreq->abort_ctx) {
+			ctx = ceph_abort_ctx_get(lreq->abort_ctx);
+			atomic_inc(&ctx->active_notifies);
+		}
+	}
+	up_read(&osdc->lock);
+
+	*pctx = ctx;
+	return active;
+}
+
+static void linger_end_notify(struct ceph_abort_ctx *ctx)
+{
+	if (!ctx)
+		return;
+
+	if (atomic_dec_and_test(&ctx->active_notifies))
+		wake_up_var(&ctx->active_notifies);
+	ceph_abort_ctx_put(ctx);
+}
+
 static void do_watch_notify(struct work_struct *w)
 {
 	struct linger_work *lwork = container_of(w, struct linger_work, work);
 	struct ceph_osd_linger_request *lreq = lwork->lreq;
+	struct ceph_abort_ctx *ctx;
 
-	if (!linger_registered(lreq)) {
-		dout("%s lreq %p not registered\n", __func__, lreq);
+	if (!linger_begin_notify(lreq, &ctx)) {
+		dout("%s lreq %p not registered or aborted\n", __func__, lreq);
 		goto out;
 	}
 
@@ -3004,6 +3033,7 @@ static void do_watch_notify(struct work_struct *w)
 	lreq->wcb(lreq->data, lwork->notify.notify_id, lreq->linger_id,
 		  lwork->notify.notifier_id, lwork->notify.payload,
 		  lwork->notify.payload_len);
+	linger_end_notify(ctx);
 
 out:
 	ceph_msg_put(lwork->notify.msg);
@@ -3014,14 +3044,16 @@ static void do_watch_error(struct work_struct *w)
 {
 	struct linger_work *lwork = container_of(w, struct linger_work, work);
 	struct ceph_osd_linger_request *lreq = lwork->lreq;
+	struct ceph_abort_ctx *ctx;
 
-	if (!linger_registered(lreq)) {
-		dout("%s lreq %p not registered\n", __func__, lreq);
+	if (!linger_begin_notify(lreq, &ctx)) {
+		dout("%s lreq %p not registered or aborted\n", __func__, lreq);
 		goto out;
 	}
 
 	dout("%s lreq %p err %d\n", __func__, lreq, lwork->error.err);
 	lreq->errcb(lreq->data, lreq->linger_id, lwork->error.err);
+	linger_end_notify(ctx);
 
 out:
 	lwork_free(lwork);
@@ -3111,7 +3143,9 @@ static void linger_reconnect_cb(struct ceph_osd_request *req)
 	dout("%s lreq %p linger_id %llu result %d last_error %d\n", __func__,
 	     lreq, lreq->linger_id, req->r_result, lreq->last_error);
 	if (req->r_result < 0) {
-		if (!lreq->last_error) {
+		if (!lreq->last_error &&
+		    !(lreq->abort_ctx &&
+		      READ_ONCE(lreq->abort_ctx->abort_err))) {
 			lreq->last_error = normalize_watch_error(req->r_result);
 			queue_watch_error(lreq);
 		}
@@ -3148,6 +3182,7 @@ static void send_linger(struct ceph_osd_linger_request *lreq)
 
 	req = ceph_osdc_alloc_request(osdc, NULL, 1, true, GFP_NOIO);
 	BUG_ON(!req);
+	req->r_abort_ctx = ceph_abort_ctx_get(lreq->abort_ctx);
 
 	target_copy(&req->r_t, &lreq->t);
 	req->r_mtime = lreq->mtime;
@@ -3199,7 +3234,9 @@ static void linger_ping_cb(struct ceph_osd_request *req)
 	if (lreq->register_gen == req->r_ops[0].watch.gen) {
 		if (!req->r_result) {
 			lreq->watch_valid_thru = req->r_start_stamp;
-		} else if (!lreq->last_error) {
+		} else if (!lreq->last_error &&
+			   !(lreq->abort_ctx &&
+			     READ_ONCE(lreq->abort_ctx->abort_err))) {
 			lreq->last_error = normalize_watch_error(req->r_result);
 			queue_watch_error(lreq);
 		}
@@ -3230,11 +3267,15 @@ static void send_linger_ping(struct ceph_osd_linger_request *lreq)
 		return;
 	}
 
+	if (lreq->abort_ctx && READ_ONCE(lreq->abort_ctx->abort_err))
+		return;
+
 	dout("%s lreq %p linger_id %llu ping_sent %lu register_gen %u\n",
 	     __func__, lreq, lreq->linger_id, now, lreq->register_gen);
 
 	req = ceph_osdc_alloc_request(osdc, NULL, 1, true, GFP_NOIO);
 	BUG_ON(!req);
+	req->r_abort_ctx = ceph_abort_ctx_get(lreq->abort_ctx);
 
 	target_copy(&req->r_t, &lreq->t);
 	osd_req_op_watch_init(req, 0, CEPH_OSD_WATCH_OP_PING, lreq->linger_id,
@@ -4825,7 +4866,8 @@ ceph_osdc_watch(struct ceph_osd_client *osdc,
 		struct ceph_object_locator *oloc,
 		rados_watchcb2_t wcb,
 		rados_watcherrcb_t errcb,
-		void *data)
+		void *data,
+		struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_osd_linger_request *lreq;
 	int ret;
@@ -4838,6 +4880,7 @@ ceph_osdc_watch(struct ceph_osd_client *osdc,
 	lreq->wcb = wcb;
 	lreq->errcb = errcb;
 	lreq->data = data;
+	lreq->abort_ctx = ceph_abort_ctx_get(abort_ctx);
 	lreq->watch_valid_thru = jiffies;
 
 	ceph_oid_copy(&lreq->t.base_oid, oid);
@@ -4875,9 +4918,12 @@ int ceph_osdc_unwatch(struct ceph_osd_client *osdc,
 	int ret;
 
 	req = ceph_osdc_alloc_request(osdc, NULL, 1, false, GFP_NOIO);
-	if (!req)
-		return -ENOMEM;
+	if (!req) {
+		ret = -ENOMEM;
+		goto out_cancel;
+	}
 
+	req->r_abort_ctx = ceph_abort_ctx_get(lreq->abort_ctx);
 	ceph_oid_copy(&req->r_base_oid, &lreq->t.base_oid);
 	ceph_oloc_copy(&req->r_base_oloc, &lreq->t.base_oloc);
 	req->r_flags = CEPH_OSD_FLAG_WRITE;
@@ -4886,20 +4932,37 @@ int ceph_osdc_unwatch(struct ceph_osd_client *osdc,
 			      lreq->linger_id, 0);
 
 	ret = ceph_osdc_alloc_messages(req, GFP_NOIO);
-	if (ret)
-		goto out_put_req;
+	if (ret) {
+		ceph_osdc_put_request(req);
+		goto out_cancel;
+	}
 
 	ceph_osdc_start_request(osdc, req);
 	linger_cancel(lreq);
 	linger_put(lreq);
 	ret = wait_request_timeout(req, opts->mount_timeout);
-
-out_put_req:
 	ceph_osdc_put_request(req);
 	return ret;
+
+out_cancel:
+	linger_cancel(lreq);
+	linger_put(lreq);
+	return ret;
 }
 EXPORT_SYMBOL(ceph_osdc_unwatch);
 
+/*
+ * Cancel watch locally without sending CEPH_OSD_WATCH_OP_UNWATCH.
+ * Releases a ref.
+ */
+void ceph_osdc_cancel_watch(struct ceph_osd_client *osdc,
+			    struct ceph_osd_linger_request *lreq)
+{
+	linger_cancel(lreq);
+	linger_put(lreq);
+}
+EXPORT_SYMBOL(ceph_osdc_cancel_watch);
+
 static int osd_req_op_notify_ack_init(struct ceph_osd_request *req, int which,
 				      u64 notify_id, u64 cookie, void *payload,
 				      u32 payload_len)
@@ -4938,7 +5001,8 @@ int ceph_osdc_notify_ack(struct ceph_osd_client *osdc,
 			 u64 notify_id,
 			 u64 cookie,
 			 void *payload,
-			 u32 payload_len)
+			 u32 payload_len,
+			 struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_osd_request *req;
 	int ret;
@@ -4947,6 +5011,7 @@ int ceph_osdc_notify_ack(struct ceph_osd_client *osdc,
 	if (!req)
 		return -ENOMEM;
 
+	req->r_abort_ctx = ceph_abort_ctx_get(abort_ctx);
 	ceph_oid_copy(&req->r_base_oid, oid);
 	ceph_oloc_copy(&req->r_base_oloc, oloc);
 	req->r_flags = CEPH_OSD_FLAG_READ;
@@ -4984,7 +5049,8 @@ int ceph_osdc_notify(struct ceph_osd_client *osdc,
 		     u32 payload_len,
 		     u32 timeout,
 		     struct page ***preply_pages,
-		     size_t *preply_len)
+		     size_t *preply_len,
+		     struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_osd_linger_request *lreq;
 	int ret;
@@ -4999,6 +5065,8 @@ int ceph_osdc_notify(struct ceph_osd_client *osdc,
 	if (!lreq)
 		return -ENOMEM;
 
+	lreq->abort_ctx = ceph_abort_ctx_get(abort_ctx);
+
 	lreq->request_pl = ceph_pagelist_alloc(GFP_NOIO);
 	if (!lreq->request_pl) {
 		ret = -ENOMEM;
@@ -5117,7 +5185,8 @@ int ceph_osdc_list_watchers(struct ceph_osd_client *osdc,
 			    struct ceph_object_id *oid,
 			    struct ceph_object_locator *oloc,
 			    struct ceph_watch_item **watchers,
-			    u32 *num_watchers)
+			    u32 *num_watchers,
+			    struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_osd_request *req;
 	struct page **pages;
@@ -5127,6 +5196,7 @@ int ceph_osdc_list_watchers(struct ceph_osd_client *osdc,
 	if (!req)
 		return -ENOMEM;
 
+	req->r_abort_ctx = ceph_abort_ctx_get(abort_ctx);
 	ceph_oid_copy(&req->r_base_oid, oid);
 	ceph_oloc_copy(&req->r_base_oloc, oloc);
 	req->r_flags = CEPH_OSD_FLAG_READ;
@@ -5172,6 +5242,72 @@ void ceph_osdc_flush_notifies(struct ceph_osd_client *osdc)
 }
 EXPORT_SYMBOL(ceph_osdc_flush_notifies);
 
+struct abort_ctx_arg {
+	struct ceph_abort_ctx *ctx;
+	int err;
+};
+
+static int abort_ctx_fn(struct ceph_osd_request *req, void *arg)
+{
+	struct abort_ctx_arg *a = arg;
+
+	if (req->r_abort_ctx == a->ctx)
+		abort_request(req, a->err);
+	return 0; /* continue iteration */
+}
+
+/*
+ * Abort all in-flight OSD and linger requests associated with @ctx with @err,
+ * and arrange for any future requests bound to @ctx to fail immediately.
+ */
+void ceph_osdc_abort_ctx(struct ceph_osd_client *osdc,
+			 struct ceph_abort_ctx *ctx, int err)
+{
+	struct abort_ctx_arg arg = {
+		.ctx = ctx,
+		.err = err,
+	};
+	struct rb_node *n;
+
+	dout("%s osdc %p ctx %p err %d\n", __func__, osdc, ctx, err);
+	down_write(&osdc->lock);
+	WRITE_ONCE(ctx->abort_err, err);
+	for_each_request(osdc, abort_ctx_fn, &arg);
+
+	for (n = rb_first(&osdc->linger_requests); n; n = rb_next(n)) {
+		struct ceph_osd_linger_request *lreq =
+			rb_entry(n, struct ceph_osd_linger_request, osdc_node);
+
+		if (lreq->abort_ctx != ctx)
+			continue;
+
+		mutex_lock(&lreq->lock);
+		linger_reg_commit_complete(lreq, err);
+		if (!lreq->is_watch &&
+		    !completion_done(&lreq->notify_finish_wait)) {
+			lreq->notify_finish_error = err;
+			complete_all(&lreq->notify_finish_wait);
+		}
+		mutex_unlock(&lreq->lock);
+	}
+	up_write(&osdc->lock);
+}
+EXPORT_SYMBOL(ceph_osdc_abort_ctx);
+
+/*
+ * Wait for any currently running watch/notify callbacks bound to @ctx to
+ * finish, without waiting for unrelated watches sharing osdc->notify_wq.
+ */
+void ceph_osdc_wait_notifies_ctx(struct ceph_abort_ctx *ctx)
+{
+	if (!ctx)
+		return;
+
+	wait_var_event(&ctx->active_notifies,
+		       !atomic_read(&ctx->active_notifies));
+}
+EXPORT_SYMBOL(ceph_osdc_wait_notifies_ctx);
+
 /*
  * Wait for the request callbacks queued on completion_wq to finish - for
  * use before freeing what those callbacks touch
@@ -5203,7 +5339,8 @@ int ceph_osdc_call(struct ceph_osd_client *osdc,
 		   const char *class, const char *method,
 		   unsigned int flags,
 		   struct page *req_page, size_t req_len,
-		   struct page **resp_pages, size_t *resp_len)
+		   struct page **resp_pages, size_t *resp_len,
+		   struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_osd_request *req;
 	int ret;
@@ -5215,6 +5352,7 @@ int ceph_osdc_call(struct ceph_osd_client *osdc,
 	if (!req)
 		return -ENOMEM;
 
+	req->r_abort_ctx = ceph_abort_ctx_get(abort_ctx);
 	ceph_oid_copy(&req->r_base_oid, oid);
 	ceph_oloc_copy(&req->r_base_oloc, oloc);
 	req->r_flags = flags;
-- 
2.48.1

