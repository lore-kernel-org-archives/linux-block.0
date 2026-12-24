Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075930;
	b=T6Ykv5ofjyrklCAW1y5jHEszOGpb2LMX5WdfCv/dLCAVbnFd5JQ9rqZhXWl2mvkUxexg
	 lDJhks49T/19I1Q2EcvU9uyhPj3S1Cr/V1lAPn3H6E+sD1jeoLTwsQepWOIZsg/1SqYc7
	 ZK3/sA7HoBO3baAgHJRRxrukISnbnATysjEIrh3bItyhPCOX704v4I8b7K4b7lLzYB0u/
	 bkYFoNa72SGHkNJ05RZuDIWtb4pk9EsJ4ACxM0WFbbs7B91KOk41VNXz/5UhtwJdczz60
	 tVFE3EdWprdKwazmi/KRxTfL96kI5SJncbwSxzJQ6foWxQIjFZGzYzM4Fc8xJWE1/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075930;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=VFbLfox+idgw5cKE2mrBwjUIXaSnf9zUoHeD4orC1G0=;
	b=RfwJIbf8z6mFsRujByLdSqeiJy+S9LwzQKSw5l6+TFl3QmPF1q+UV3fbwSVAHJUuI7xl
	 VdvEHgw8ZQRB1zrXOG/KywFKVqkxRZGXCqXWFfXHYigODA4hRzR6K6pJ5w4vJW+cPoVse
	 3Dgh4b/jxJyV6X0z1QIsvloaPsARLcozlGGog14+EKXVq2LVJBOyrj4xODQKUk6vOX2+m
	 2ttFhEvuyvYzS09+/6soKVaJUZujSA/38ILvBUU9HZsEBU102eB6K6j5h6Mo+E8en+oRY
	 mJKaklXF+bC6YB2GzcW46kHw7FvxQCWFPpD+1rhAfOG7AyWT1QlMRMXeAMex+T6eqUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532D5606A31F;
	Thu, 24 Dec 2026 01:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 532D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jvrv44P9Lz4894;
	Thu, 24 Dec 2026 09:32:00 +0800 (CST)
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
Subject: [PATCH v4 3/3] rbd: add "full-force" unmap option
Date: Thu, 24 Dec 2026 09:31:58 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261224013158.3127796-1-dlzhangak@isoftstone.com>
References: <20261224013158.3127796-1-dlzhangak@isoftstone.com>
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
X-SOURCE-IP: 221.226.109.28 unknown Thu, 24 Dec 2026 09:32:00 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2C760F.000 by FangMail milter!
X-FangMail-Envelope: 1798075920/4jvrv44P9Lz4894/6B2C760F.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798075920.6B2C760F.000
X-FangMail-Outinfo: 1798075920/6B2C760F.000/4jvrv44P9Lz4894/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798075922.6B2C760F.000.4jvrv44P9Lz4894@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2C760F.000/4jvrv44P9Lz4894

Currently there is no way to unmap an rbd device if the Ceph cluster
becomes permanently inaccessible while I/O or lock/watch/mon requests
are in flight, because "force" still waits for running requests to
complete.

Add a "full-force" option to /sys/bus/rbd/remove{,_single_major} that
implies "force" and aborts all in-flight and new requests for the
target device (and its parent chain):

- Allocate a per-device ceph_abort_ctx shared across its parent chain
  and bind all OSD, linger, cls_lock, and MON requests to it so local
  abortion only cancels requests belonging to the target device.
- Add RBD_DEV_FLAG_ABORTING and rbd_dev_abort() to fail new and
  in-flight I/O, cancel watch and unlock locally, and rescue mappings
  already stuck in RBD_DEV_FLAG_REMOVING from a prior normal or "force"
  unmap.  Writes that fail with EIO may still reach the image if the
  OSDs receive them before the client is blocklisted.
- Keep rbd_dev on rbd_dev_list until rbd_dev_image_release() completes
  so a rescue "full-force" write can still locate a device stuck in
  teardown; as a side effect, a concurrent plain or "force" remove
  during teardown now returns -EINPROGRESS instead of -ENOENT.
- Skip network unlock and unwatch even on a healthy cluster: any held
  watch stays on the OSD until it times out, while any held exclusive
  lock remains until the next lock owner breaks it and blocklists the
  client address (affecting sibling mappings on the same ceph_client,
  including a same-host remap, unless mapped with "noshare").
- Switch rbd_unregister_watch() to ceph_osdc_wait_notifies_ctx() and
  remove the now-unused ceph_osdc_flush_notifies().

Link: https://tracker.ceph.com/issues/47808
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 Documentation/ABI/testing/sysfs-bus-rbd |  24 ++-
 drivers/block/rbd.c                     | 214 +++++++++++++++++++-----
 include/linux/ceph/osd_client.h         |   1 -
 net/ceph/osd_client.c                   |  11 --
 4 files changed, 192 insertions(+), 58 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-rbd b/Documentation/ABI/testing/sysfs-bus-rbd
index 417a2fe21be1..fef8159d2615 100644
--- a/Documentation/ABI/testing/sysfs-bus-rbd
+++ b/Documentation/ABI/testing/sysfs-bus-rbd
@@ -23,17 +23,39 @@ Contact:	Sage Weil <sage@newdream.net>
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
+		Writes that fail with EIO after "full-force" may still reach
+		the image if the OSDs receive them before the client is
+		blocklisted (and without exclusive-lock, nothing blocklists
+		the client).
+
+		"full-force" skips network unlock and unwatch even when the
+		cluster is healthy.  Any held watch stays on the OSD until it
+		times out, while any held exclusive lock remains until the
+		next lock owner breaks it and blocklists this client's address
+		-- terminating any other mappings sharing the same ceph_client
+		unless mapped with "noshare".  Mapping the image again on the
+		same host without "noshare" will likewise cause krbd to
+		blocklist its own shared client, failing the new map with
+		ESHUTDOWN and taking down sibling mappings on that client.
+
 
 What:		/sys/bus/rbd/add_single_major
 Date:		Dec, 2013
diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 3c16b48655b4..62b9d8e3f692 100644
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
-			    CEPH_CLS_LOCK_EXCLUSIVE, "", "", "", 0, NULL);
+			    CEPH_CLS_LOCK_EXCLUSIVE, "", "", "", 0,
+			    rbd_dev->abort_ctx);
 	if (ret != -EBUSY || broke_lock) {
 		if (ret == -EEXIST)
 			ret = 0; /* already locked by myself */
@@ -1742,7 +1747,7 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_lock_info(osdc, &oid, &rbd_dev->header_oloc,
 				 RBD_LOCK_NAME, &lock_type, &lock_tag,
-				 &lockers, &num_lockers, NULL);
+				 &lockers, &num_lockers, rbd_dev->abort_ctx);
 	if (ret) {
 		if (ret == -ENOENT)
 			goto again;
@@ -1760,7 +1765,7 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_break_lock(osdc, &oid, &rbd_dev->header_oloc,
 				  RBD_LOCK_NAME, lockers[0].id.cookie,
-				  &lockers[0].id.name, NULL);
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
-			      "", NULL);
+			      "", rbd_dev->abort_ctx);
 	if (ret && ret != -ENOENT)
 		rbd_warn(rbd_dev, "failed to unlock object map: %d", ret);
 }
@@ -1841,7 +1849,7 @@ static int __rbd_object_map_load(struct rbd_device *rbd_dev)
 	rbd_object_map_name(rbd_dev, rbd_dev->spec->snap_id, &oid);
 	ret = ceph_osdc_call(osdc, &oid, &rbd_dev->header_oloc,
 			     "rbd", "object_map_load", CEPH_OSD_FLAG_READ,
-			     NULL, 0, pages, &reply_len, NULL);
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
-			    RBD_LOCK_TAG, "", 0, NULL);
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
-			      RBD_LOCK_NAME, rbd_dev->lock_cookie, NULL);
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
-				RBD_NOTIFY_TIMEOUT, preply_pages, preply_len, NULL);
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
-				 &lock_type, &lock_tag, &lockers, &num_lockers, NULL);
+				 &lock_type, &lock_tag, &lockers, &num_lockers,
+				 rbd_dev->abort_ctx);
 	if (ret) {
 		rbd_warn(rbd_dev, "failed to get header lockers: %d", ret);
 		return ERR_PTR(ret);
@@ -3956,7 +3982,7 @@ static int find_watcher(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_list_watchers(osdc, &rbd_dev->header_oid,
 				      &rbd_dev->header_oloc, &watchers,
-				      &num_watchers, NULL);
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
-					  locker->id.cookie, &locker->id.name, NULL);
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
-				   buf, buf_size, NULL);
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
-				 rbd_watch_errcb, rbd_dev, NULL);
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
-				  RBD_LOCK_TAG, cookie, NULL);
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
-			     &reply_page, &inbound_size, NULL);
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
@@ -5640,7 +5704,7 @@ static int __get_parent_info(struct rbd_device *rbd_dev,
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "parent_get", CEPH_OSD_FLAG_READ,
 			     req_page, sizeof(u64), &reply_page, &reply_len,
-			     NULL);
+			     rbd_dev->abort_ctx);
 	if (ret)
 		return ret == -EOPNOTSUPP ? 1 : ret;
 
@@ -5653,7 +5717,7 @@ static int __get_parent_info(struct rbd_device *rbd_dev,
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "parent_overlap_get", CEPH_OSD_FLAG_READ,
 			     req_page, sizeof(u64), &reply_page, &reply_len,
-			     NULL);
+			     rbd_dev->abort_ctx);
 	if (ret)
 		return ret;
 
@@ -5688,7 +5752,7 @@ static int __get_parent_info_legacy(struct rbd_device *rbd_dev,
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "get_parent", CEPH_OSD_FLAG_READ,
 			     req_page, sizeof(u64), &reply_page, &reply_len,
-			     NULL);
+			     rbd_dev->abort_ctx);
 	if (ret)
 		return ret;
 
@@ -6540,8 +6604,13 @@ static void rbd_dev_image_unlock(struct rbd_device *rbd_dev)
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
@@ -6755,9 +6824,11 @@ static int rbd_dev_probe_parent(struct rbd_device *rbd_dev, int depth)
 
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
@@ -7237,12 +7308,44 @@ static void rbd_dev_remove_parent(struct rbd_device *rbd_dev)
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
@@ -7250,14 +7353,16 @@ static ssize_t do_rbd_remove(const char *buf, size_t count)
 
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
@@ -7274,17 +7379,33 @@ static ssize_t do_rbd_remove(const char *buf, size_t count)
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
 
+	if (already_removing) {
+		rbd_dev_abort(rbd_dev);
+		wait_for_completion(&rbd_dev->remove_done);
+		put_device(&rbd_dev->dev);
+		return count;
+	}
+
+	if (full_force)
+		rbd_dev_abort(rbd_dev);
+
 	if (force) {
 		/*
 		 * Prevent new IO from being queued and wait for existing
@@ -7297,14 +7418,17 @@ static ssize_t do_rbd_remove(const char *buf, size_t count)
 	}
 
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
diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 0848538d37a8..9ae88c2b70da 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -587,7 +587,6 @@ extern int ceph_osdc_wait_request(struct ceph_osd_client *osdc,
 				  struct ceph_osd_request *req);
 extern void ceph_osdc_sync(struct ceph_osd_client *osdc);
 
-extern void ceph_osdc_flush_notifies(struct ceph_osd_client *osdc);
 extern void ceph_osdc_flush_completions(struct ceph_osd_client *osdc);
 void ceph_osdc_maybe_request_map(struct ceph_osd_client *osdc);
 
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 5ec7cca3f927..f0fcbd994d33 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -5343,17 +5343,6 @@ int ceph_osdc_list_watchers(struct ceph_osd_client *osdc,
 }
 EXPORT_SYMBOL(ceph_osdc_list_watchers);
 
-/*
- * Call all pending notify callbacks - for use after a watch is
- * unregistered, to make sure no more callbacks for it will be invoked
- */
-void ceph_osdc_flush_notifies(struct ceph_osd_client *osdc)
-{
-	dout("%s osdc %p\n", __func__, osdc);
-	flush_workqueue(osdc->notify_wq);
-}
-EXPORT_SYMBOL(ceph_osdc_flush_notifies);
-
 struct abort_ctx_arg {
 	struct ceph_abort_ctx *ctx;
 	int err;
-- 
2.48.1

