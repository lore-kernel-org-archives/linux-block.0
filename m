Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419717;
	b=Do1ruw17v+uT8x0TAdJ2xAKxSzhBpS76V0viIvd7hfWjyAqvdR30+mu4+bzdr4LBOM7G
	 ytI1AX20ej3bcssH/xtFKCKGU0gY2UYMMubhCDgAsn5eYx9IYibhqDytnQToh8WPXZpuy
	 DQ8D3rHRaXGIutg7PXhXIMvUrujeyzAQsWoqjMaOMqE+JDBCMwmYGwODGrahb7Kdd/xKV
	 m91TFYrasDiPRAsdJNlQIiNdBNdQ5awRSO52lXPkBPcWW2Ge3lJY+oYwBJZw6339SUDqf
	 l66RMBQlb5R9Mv8/1ISgKPP4UquM8pXpQzv3/8kLncSQehfYoT8rqC32WFOne/IfHLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419717;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=ph79Se2Ul/arN7RDd2LUZpXGWFA3VYnLLh/GqZ9CT1s=;
	b=GDfOxmTllzutWIzDdqJ1lPUHeVZ8/oKGeagh61mex+g47LDRUrhaYTcrIdEduibTMtN7
	 1asAdBt2K2iwBuEH9siD9xLP7PcJiGo5C+NoMy7LKi35pgserrnWavTU28uHhRwGfm1sS
	 AQ4UWOpzt4v/azs+NWYpJ9S4CSDKT8W/MuXacIle2AgUeYgyGXXIcgWwGx9XHPT1Ph/eh
	 1UEPtqjBu1xuLvyzm5B/7fHeDi2S5HFTbA/zuKYLq4j1NUhFWIJHViZwGwD9HmGRGTo4x
	 nZ8lT6RzuJTyk7nWGR3YIWNOsd0jCoBiXtQ6s41Lg235YKgoWd4HkZdQDAH7Jed5sFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4992606A32C;
	Mon, 28 Dec 2026 01:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4992606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jyJ2M0WCVz3sxh;
	Mon, 28 Dec 2026 09:01:47 +0800 (CST)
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
Subject: [PATCH v5 2/3] libceph: add per-owner abort context and abortable helpers
Date: Mon, 28 Dec 2026 09:01:44 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261228010145.4114807-1-dlzhangak@isoftstone.com>
References: <20261228010145.4114807-1-dlzhangak@isoftstone.com>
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
X-SOURCE-IP: 221.226.109.28 unknown Mon, 28 Dec 2026 09:01:47 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B31B4FA.000 by FangMail milter!
X-FangMail-Envelope: 1798419707/4jyJ2M0WCVz3sxh/6B31B4FA.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798419707.6B31B4FA.000
X-FangMail-Outinfo: 1798419707/6B31B4FA.000/4jyJ2M0WCVz3sxh/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798419707.6B31B4FA.000.4jyJ2M0WCVz3sxh@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B31B4FA.000/4jyJ2M0WCVz3sxh

Add a refcounted struct ceph_abort_ctx so a caller sharing a ceph_client
(such as an individual rbd device and its parent chain) can abort its
own in-flight and future OSD, linger, and MON requests without aborting
in-flight requests belonging to other users of the same client:

- Add ceph_abort_ctx_{alloc,get,put}() and
  ceph_wait_for_latest_osdmap_abortable().
- Add ceph_osdc_abort_ctx(), per-ctx active watch/notify callback
  tracking with ceph_osdc_wait_notifies_ctx(), ceph_osdc_cancel_watch(),
  and an optional abort_ctx parameter on rbd-only OSD/cls_lock helpers.
- Add ceph_monc_abort_ctx() and abortable variants of
  ceph_monc_{wait_osdmap,get_version,blocklist_add}().
- Finish any leftover async generic requests (such as map checks from
  ceph_monc_get_version_async()) in ceph_monc_stop() instead of leaking
  them when the last client user aborts while the MON is unreachable.

Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 drivers/block/rbd.c                  |  39 +++---
 include/linux/ceph/cls_lock_client.h |  15 ++-
 include/linux/ceph/libceph.h         |   3 +
 include/linux/ceph/mon_client.h      |  12 ++
 include/linux/ceph/osd_client.h      |  22 +++-
 include/linux/ceph/types.h           |  16 +++
 net/ceph/ceph_common.c               |  55 ++++++++-
 net/ceph/cls_lock_client.c           |  29 +++--
 net/ceph/mon_client.c                | 145 +++++++++++++++++-----
 net/ceph/osd_client.c                | 177 +++++++++++++++++++++++----
 10 files changed, 416 insertions(+), 97 deletions(-)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 49dee02004b6..3c16b48655b4 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -1731,7 +1731,7 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 again:
 	ret = ceph_cls_lock(osdc, &oid, &rbd_dev->header_oloc, RBD_LOCK_NAME,
-			    CEPH_CLS_LOCK_EXCLUSIVE, "", "", "", 0);
+			    CEPH_CLS_LOCK_EXCLUSIVE, "", "", "", 0, NULL);
 	if (ret != -EBUSY || broke_lock) {
 		if (ret == -EEXIST)
 			ret = 0; /* already locked by myself */
@@ -1742,7 +1742,7 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_lock_info(osdc, &oid, &rbd_dev->header_oloc,
 				 RBD_LOCK_NAME, &lock_type, &lock_tag,
-				 &lockers, &num_lockers);
+				 &lockers, &num_lockers, NULL);
 	if (ret) {
 		if (ret == -ENOENT)
 			goto again;
@@ -1760,7 +1760,7 @@ static int rbd_object_map_lock(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_break_lock(osdc, &oid, &rbd_dev->header_oloc,
 				  RBD_LOCK_NAME, lockers[0].id.cookie,
-				  &lockers[0].id.name);
+				  &lockers[0].id.name, NULL);
 	ceph_free_lockers(lockers, num_lockers);
 	if (ret) {
 		if (ret == -ENOENT)
@@ -1783,7 +1783,7 @@ static void rbd_object_map_unlock(struct rbd_device *rbd_dev)
 	rbd_object_map_name(rbd_dev, CEPH_NOSNAP, &oid);
 
 	ret = ceph_cls_unlock(osdc, &oid, &rbd_dev->header_oloc, RBD_LOCK_NAME,
-			      "");
+			      "", NULL);
 	if (ret && ret != -ENOENT)
 		rbd_warn(rbd_dev, "failed to unlock object map: %d", ret);
 }
@@ -1841,7 +1841,7 @@ static int __rbd_object_map_load(struct rbd_device *rbd_dev)
 	rbd_object_map_name(rbd_dev, rbd_dev->spec->snap_id, &oid);
 	ret = ceph_osdc_call(osdc, &oid, &rbd_dev->header_oloc,
 			     "rbd", "object_map_load", CEPH_OSD_FLAG_READ,
-			     NULL, 0, pages, &reply_len);
+			     NULL, 0, pages, &reply_len, NULL);
 	if (ret)
 		goto out;
 
@@ -3686,7 +3686,7 @@ static int rbd_lock(struct rbd_device *rbd_dev)
 	format_lock_cookie(rbd_dev, cookie);
 	ret = ceph_cls_lock(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			    RBD_LOCK_NAME, CEPH_CLS_LOCK_EXCLUSIVE, cookie,
-			    RBD_LOCK_TAG, "", 0);
+			    RBD_LOCK_TAG, "", 0, NULL);
 	if (ret && ret != -EEXIST)
 		return ret;
 
@@ -3706,7 +3706,7 @@ static void rbd_unlock(struct rbd_device *rbd_dev)
 		rbd_dev->lock_cookie[0] == '\0');
 
 	ret = ceph_cls_unlock(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
-			      RBD_LOCK_NAME, rbd_dev->lock_cookie);
+			      RBD_LOCK_NAME, rbd_dev->lock_cookie, NULL);
 	if (ret && ret != -ENOENT)
 		rbd_warn(rbd_dev, "failed to unlock header: %d", ret);
 
@@ -3738,7 +3738,7 @@ static int __rbd_notify_op_lock(struct rbd_device *rbd_dev,
 
 	return ceph_osdc_notify(osdc, &rbd_dev->header_oid,
 				&rbd_dev->header_oloc, buf, buf_size,
-				RBD_NOTIFY_TIMEOUT, preply_pages, preply_len);
+				RBD_NOTIFY_TIMEOUT, preply_pages, preply_len, NULL);
 }
 
 static void rbd_notify_op_lock(struct rbd_device *rbd_dev,
@@ -3893,7 +3893,7 @@ static struct ceph_locker *get_lock_owner_info(struct rbd_device *rbd_dev)
 
 	ret = ceph_cls_lock_info(osdc, &rbd_dev->header_oid,
 				 &rbd_dev->header_oloc, RBD_LOCK_NAME,
-				 &lock_type, &lock_tag, &lockers, &num_lockers);
+				 &lock_type, &lock_tag, &lockers, &num_lockers, NULL);
 	if (ret) {
 		rbd_warn(rbd_dev, "failed to get header lockers: %d", ret);
 		return ERR_PTR(ret);
@@ -3956,7 +3956,7 @@ static int find_watcher(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_list_watchers(osdc, &rbd_dev->header_oid,
 				      &rbd_dev->header_oloc, &watchers,
-				      &num_watchers);
+				      &num_watchers, NULL);
 	if (ret) {
 		rbd_warn(rbd_dev, "failed to get watchers: %d", ret);
 		return ret;
@@ -4048,7 +4048,7 @@ static int rbd_try_lock(struct rbd_device *rbd_dev)
 
 		ret = ceph_cls_break_lock(&client->osdc, &rbd_dev->header_oid,
 					  &rbd_dev->header_oloc, RBD_LOCK_NAME,
-					  locker->id.cookie, &locker->id.name);
+					  locker->id.cookie, &locker->id.name, NULL);
 		if (ret && ret != -ENOENT) {
 			rbd_warn(rbd_dev, "failed to break header lock: %d",
 				 ret);
@@ -4397,7 +4397,7 @@ static void __rbd_acknowledge_notify(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_notify_ack(osdc, &rbd_dev->header_oid,
 				   &rbd_dev->header_oloc, notify_id, cookie,
-				   buf, buf_size);
+				   buf, buf_size, NULL);
 	if (ret)
 		rbd_warn(rbd_dev, "acknowledge_notify failed: %d", ret);
 }
@@ -4515,7 +4515,7 @@ static int __rbd_register_watch(struct rbd_device *rbd_dev)
 
 	handle = ceph_osdc_watch(osdc, &rbd_dev->header_oid,
 				 &rbd_dev->header_oloc, rbd_watch_cb,
-				 rbd_watch_errcb, rbd_dev);
+				 rbd_watch_errcb, rbd_dev, NULL);
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
 
@@ -4591,7 +4591,7 @@ static void rbd_reacquire_lock(struct rbd_device *rbd_dev)
 	ret = ceph_cls_set_cookie(osdc, &rbd_dev->header_oid,
 				  &rbd_dev->header_oloc, RBD_LOCK_NAME,
 				  CEPH_CLS_LOCK_EXCLUSIVE, rbd_dev->lock_cookie,
-				  RBD_LOCK_TAG, cookie);
+				  RBD_LOCK_TAG, cookie, NULL);
 	if (ret) {
 		if (ret != -EOPNOTSUPP)
 			rbd_warn(rbd_dev, "failed to update lock cookie: %d",
@@ -4704,7 +4704,7 @@ static int rbd_obj_method_sync(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_call(osdc, oid, oloc, RBD_DRV_NAME, method_name,
 			     CEPH_OSD_FLAG_READ, req_page, outbound_size,
-			     &reply_page, &inbound_size);
+			     &reply_page, &inbound_size, NULL);
 	if (!ret) {
 		memcpy(inbound, page_address(reply_page), inbound_size);
 		ret = inbound_size;
@@ -5639,7 +5639,8 @@ static int __get_parent_info(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "parent_get", CEPH_OSD_FLAG_READ,
-			     req_page, sizeof(u64), &reply_page, &reply_len);
+			     req_page, sizeof(u64), &reply_page, &reply_len,
+			     NULL);
 	if (ret)
 		return ret == -EOPNOTSUPP ? 1 : ret;
 
@@ -5651,7 +5652,8 @@ static int __get_parent_info(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "parent_overlap_get", CEPH_OSD_FLAG_READ,
-			     req_page, sizeof(u64), &reply_page, &reply_len);
+			     req_page, sizeof(u64), &reply_page, &reply_len,
+			     NULL);
 	if (ret)
 		return ret;
 
@@ -5685,7 +5687,8 @@ static int __get_parent_info_legacy(struct rbd_device *rbd_dev,
 
 	ret = ceph_osdc_call(osdc, &rbd_dev->header_oid, &rbd_dev->header_oloc,
 			     "rbd", "get_parent", CEPH_OSD_FLAG_READ,
-			     req_page, sizeof(u64), &reply_page, &reply_len);
+			     req_page, sizeof(u64), &reply_page, &reply_len,
+			     NULL);
 	if (ret)
 		return ret;
 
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
index dbab1e19ae5a..bd291810fcc1 100644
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
@@ -1313,6 +1386,8 @@ EXPORT_SYMBOL(ceph_monc_init);
 
 void ceph_monc_stop(struct ceph_mon_client *monc)
 {
+	struct rb_node *n;
+
 	dout("stop\n");
 
 	mutex_lock(&monc->mutex);
@@ -1333,7 +1408,13 @@ void ceph_monc_stop(struct ceph_mon_client *monc)
 
 	ceph_auth_destroy(monc->auth);
 
-	WARN_ON(!RB_EMPTY_ROOT(&monc->generic_request_tree));
+	while ((n = rb_first(&monc->generic_request_tree))) {
+		struct ceph_mon_generic_request *req =
+			rb_entry(n, struct ceph_mon_generic_request, node);
+
+		WARN_ON(!req->complete_cb);
+		finish_generic_request(req);
+	}
 
 	ceph_msg_put(monc->m_auth);
 	ceph_msg_put(monc->m_auth_reply);
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 51078600459e..5ec7cca3f927 100644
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
@@ -503,6 +504,7 @@ static void ceph_osdc_release_request(struct kref *kref)
 
 	target_destroy(&req->r_t);
 	ceph_put_snap_context(req->r_snapc);
+	ceph_abort_ctx_put(req->r_abort_ctx);
 
 	if (req->r_mempool)
 		mempool_free(req, req->r_osdc->req_mempool);
@@ -2482,6 +2484,11 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 	if (osdc->abort_err) {
 		dout("req %p abort_err %d\n", req, osdc->abort_err);
 		err = osdc->abort_err;
+	} else if (req->r_abort_ctx &&
+		   READ_ONCE(req->r_abort_ctx->abort_err)) {
+		err = READ_ONCE(req->r_abort_ctx->abort_err);
+		dout("req %p ctx %p abort_err %d\n", req, req->r_abort_ctx,
+		     err);
 	} else if (sparse_read_overflows(req)) {
 		dout("req %p sparse read overflows its buffer\n", req);
 		err = -EIO;
@@ -2863,6 +2870,7 @@ static void linger_release(struct kref *kref)
 		ceph_release_page_vector(lreq->notify_id_pages, 1);
 
 	target_destroy(&lreq->t);
+	ceph_abort_ctx_put(lreq->abort_ctx);
 	kfree(lreq);
 }
 
@@ -2958,18 +2966,6 @@ static bool __linger_registered(struct ceph_osd_linger_request *lreq)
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
@@ -3063,13 +3059,46 @@ static void lwork_queue(struct linger_work *lwork)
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
 
@@ -3080,6 +3109,7 @@ static void do_watch_notify(struct work_struct *w)
 	lreq->wcb(lreq->data, lwork->notify.notify_id, lreq->linger_id,
 		  lwork->notify.notifier_id, lwork->notify.payload,
 		  lwork->notify.payload_len);
+	linger_end_notify(ctx);
 
 out:
 	ceph_msg_put(lwork->notify.msg);
@@ -3090,14 +3120,16 @@ static void do_watch_error(struct work_struct *w)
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
@@ -3187,7 +3219,9 @@ static void linger_reconnect_cb(struct ceph_osd_request *req)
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
@@ -3224,6 +3258,7 @@ static void send_linger(struct ceph_osd_linger_request *lreq)
 
 	req = ceph_osdc_alloc_request(osdc, NULL, 1, true, GFP_NOIO);
 	BUG_ON(!req);
+	req->r_abort_ctx = ceph_abort_ctx_get(lreq->abort_ctx);
 
 	target_copy(&req->r_t, &lreq->t);
 	req->r_mtime = lreq->mtime;
@@ -3275,7 +3310,9 @@ static void linger_ping_cb(struct ceph_osd_request *req)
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
@@ -3306,11 +3343,15 @@ static void send_linger_ping(struct ceph_osd_linger_request *lreq)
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
@@ -4937,7 +4978,8 @@ ceph_osdc_watch(struct ceph_osd_client *osdc,
 		struct ceph_object_locator *oloc,
 		rados_watchcb2_t wcb,
 		rados_watcherrcb_t errcb,
-		void *data)
+		void *data,
+		struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_osd_linger_request *lreq;
 	int ret;
@@ -4950,6 +4992,7 @@ ceph_osdc_watch(struct ceph_osd_client *osdc,
 	lreq->wcb = wcb;
 	lreq->errcb = errcb;
 	lreq->data = data;
+	lreq->abort_ctx = ceph_abort_ctx_get(abort_ctx);
 	lreq->watch_valid_thru = jiffies;
 
 	ceph_oid_copy(&lreq->t.base_oid, oid);
@@ -4992,6 +5035,7 @@ int ceph_osdc_unwatch(struct ceph_osd_client *osdc,
 		goto out_cancel;
 	}
 
+	req->r_abort_ctx = ceph_abort_ctx_get(lreq->abort_ctx);
 	ceph_oid_copy(&req->r_base_oid, &lreq->t.base_oid);
 	ceph_oloc_copy(&req->r_base_oloc, &lreq->t.base_oloc);
 	req->r_flags = CEPH_OSD_FLAG_WRITE;
@@ -5019,6 +5063,18 @@ int ceph_osdc_unwatch(struct ceph_osd_client *osdc,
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
@@ -5057,7 +5113,8 @@ int ceph_osdc_notify_ack(struct ceph_osd_client *osdc,
 			 u64 notify_id,
 			 u64 cookie,
 			 void *payload,
-			 u32 payload_len)
+			 u32 payload_len,
+			 struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_osd_request *req;
 	int ret;
@@ -5066,6 +5123,7 @@ int ceph_osdc_notify_ack(struct ceph_osd_client *osdc,
 	if (!req)
 		return -ENOMEM;
 
+	req->r_abort_ctx = ceph_abort_ctx_get(abort_ctx);
 	ceph_oid_copy(&req->r_base_oid, oid);
 	ceph_oloc_copy(&req->r_base_oloc, oloc);
 	req->r_flags = CEPH_OSD_FLAG_READ;
@@ -5103,7 +5161,8 @@ int ceph_osdc_notify(struct ceph_osd_client *osdc,
 		     u32 payload_len,
 		     u32 timeout,
 		     struct page ***preply_pages,
-		     size_t *preply_len)
+		     size_t *preply_len,
+		     struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_osd_linger_request *lreq;
 	int ret;
@@ -5118,6 +5177,8 @@ int ceph_osdc_notify(struct ceph_osd_client *osdc,
 	if (!lreq)
 		return -ENOMEM;
 
+	lreq->abort_ctx = ceph_abort_ctx_get(abort_ctx);
+
 	lreq->request_pl = ceph_pagelist_alloc(GFP_NOIO);
 	if (!lreq->request_pl) {
 		ret = -ENOMEM;
@@ -5236,7 +5297,8 @@ int ceph_osdc_list_watchers(struct ceph_osd_client *osdc,
 			    struct ceph_object_id *oid,
 			    struct ceph_object_locator *oloc,
 			    struct ceph_watch_item **watchers,
-			    u32 *num_watchers)
+			    u32 *num_watchers,
+			    struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_osd_request *req;
 	struct page **pages;
@@ -5246,6 +5308,7 @@ int ceph_osdc_list_watchers(struct ceph_osd_client *osdc,
 	if (!req)
 		return -ENOMEM;
 
+	req->r_abort_ctx = ceph_abort_ctx_get(abort_ctx);
 	ceph_oid_copy(&req->r_base_oid, oid);
 	ceph_oloc_copy(&req->r_base_oloc, oloc);
 	req->r_flags = CEPH_OSD_FLAG_READ;
@@ -5291,6 +5354,72 @@ void ceph_osdc_flush_notifies(struct ceph_osd_client *osdc)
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
@@ -5322,7 +5451,8 @@ int ceph_osdc_call(struct ceph_osd_client *osdc,
 		   const char *class, const char *method,
 		   unsigned int flags,
 		   struct page *req_page, size_t req_len,
-		   struct page **resp_pages, size_t *resp_len)
+		   struct page **resp_pages, size_t *resp_len,
+		   struct ceph_abort_ctx *abort_ctx)
 {
 	struct ceph_osd_request *req;
 	int ret;
@@ -5334,6 +5464,7 @@ int ceph_osdc_call(struct ceph_osd_client *osdc,
 	if (!req)
 		return -ENOMEM;
 
+	req->r_abort_ctx = ceph_abort_ctx_get(abort_ctx);
 	ceph_oid_copy(&req->r_base_oid, oid);
 	ceph_oloc_copy(&req->r_base_oloc, oloc);
 	req->r_flags = flags;
-- 
2.48.1

