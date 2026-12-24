Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075929;
	b=NEJBujyryWwekpXX5W4T/RYsW/95i4cQ2UrCjTHVIS0In6gEqjNhD1i6UgsH93+GEtwX
	 cXifTSEAvejx0xtksMeqZa8ivpM4zZKSHdd7nJLT8zrDgDNPHNZ9BnpnyXZUOXZkzlE7R
	 Ftq6bSwEAm8ZJAhTUyNNWgqju6bjZqYPbthRjM/w0sJNc5N7rWRskXmrhBrub3z3uaybc
	 R0VEAeW4M/PCVAC8Z7BNdrvePlJNLQo5LVewf3cwTREmbrG+OiYUinL8FdOQffvppdykl
	 MRxh02uYlQMgow94iG79l19ZZzPtXVyjnHqbH/JlyK4bCZ5+DTQxf1R++Up1Kbr9k0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075929;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=pNUNvBLbvCi0p98OZeINI/N4alJbPRXYzhxwf8/prLo=;
	b=Zuq1v0ejAtJkjlf+krkUjs3jBTcpOpCgYHi7rLS3R/ttFWoJeCnEyoj4q20BjNTbzinr
	 En1U0w/XAMpi9XdpXFp0HazY9tgSu9BHX73+w8zRajap9sFAViJ13QR229fltQpKVXy1T
	 Y0Xp0pltB3Wbl7Y1zcKAHY0uzUW+ijKZEuRaLGVfjUJ4AG1l9kHqayQlJFVz+FnU5sgn7
	 ff0+M0CVtaO+fNI+3xmNFQqAxciWYTpmpuMfm6N4f1ajz6pYw8UKfWnUeyCpE9dqIp2oi
	 nP0ukBLcxxSqA9e3JfHNBKuFmY7elgn7aT/aHZTxa1QXOFMUe3C7yp7XgOAJg65rL2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F435606A333;
	Thu, 24 Dec 2026 01:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F435606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jvrv34z4xz49l2;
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
Subject: [PATCH v4 1/3] libceph: cancel linger on ceph_osdc_unwatch() allocation failure
Date: Thu, 24 Dec 2026 09:31:56 +0800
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
X-SOURCE-IP: 221.226.109.28 unknown Thu, 24 Dec 2026 09:31:59 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2C760F.000 by FangMail milter!
X-FangMail-Envelope: 1798075919/4jvrv34z4xz49l2/6B2C760F.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798075919.6B2C760F.000
X-FangMail-Outinfo: 1798075919/6B2C760F.000/4jvrv34z4xz49l2/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798075919.6B2C760F.000.4jvrv34z4xz49l2@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2C760F.000/4jvrv34z4xz49l2

If ceph_osdc_alloc_request() or ceph_osdc_alloc_messages() fails in
ceph_osdc_unwatch(), the function returns early without calling
linger_cancel() or linger_put().  The sole caller,
__rbd_unregister_watch(), clears rbd_dev->watch_handle unconditionally,
leaving the linger request registered and leaking the caller's
reference.  If another mapping keeps the ceph_client alive, a queued or
incoming watch notification can still invoke rbd_watch_cb() after
rbd_device has been freed.

Cancel the linger locally and drop the caller's reference on both
allocation failure paths, while keeping the existing cancellation before
wait_request_timeout() so a timeout does not drop the reference twice.

Fixes: 922dab613417 ("libceph, rbd: ceph_osd_linger_request, watch/notify v2")
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 net/ceph/osd_client.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 683695e38ffb..51078600459e 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4987,8 +4987,10 @@ int ceph_osdc_unwatch(struct ceph_osd_client *osdc,
 	int ret;
 
 	req = ceph_osdc_alloc_request(osdc, NULL, 1, false, GFP_NOIO);
-	if (!req)
-		return -ENOMEM;
+	if (!req) {
+		ret = -ENOMEM;
+		goto out_cancel;
+	}
 
 	ceph_oid_copy(&req->r_base_oid, &lreq->t.base_oid);
 	ceph_oloc_copy(&req->r_base_oloc, &lreq->t.base_oloc);
@@ -4998,17 +5000,22 @@ int ceph_osdc_unwatch(struct ceph_osd_client *osdc,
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
 
-- 
2.48.1

