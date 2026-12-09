Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816018;
	b=mHUPUl+nOANBjSGMsesmygl7EGXcqBy9fiiuLgEqteqehxxUVFmY1zeRv1xTzd1z7o6j
	 xcla5IdQb/s0Hg/vus0SNvoZlnKzjCw9Q4L0DRit6LmXRuV/VGxZRyPUt0a0UEDZxIADb
	 /rgPVFliwf4Lg99eGdHRbfPO+eAZ+yVw1Bg31F7OoV2C1OFx1QHIlNpNxSMf55fhNLqTi
	 Rtr1dC7vDItjFbKsCuiP65zD/SvqdRPMf5vQsjSJtP7IWDFwPTmx9MNQn4Bh6JwMrLc4M
	 7tUuy2wN25gxeJffrU8sKr3Y1YiHoifU0yLf45KsEnTgB8ttWBUdDstcJNQYcO7diCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aJQqYCHpKZYeGLCUaLwPwJtxJgVZthuQVD8X4uTLOMo=;
	b=Z4Rq5BtCneb/icp0pSFadCF5YiGFESTZ3E89kfpfUb0VMwzxJyDm9or7nGK1mPxWGoUK
	 4gMeIZmlKbHYnxuaEXVcMsGdiri+0TyHeJqzHm2fYaKuFw/v75UBA7pQpyghB1hHV9wfx
	 cKuq7L37OjYaz7/IQoWKGhhLyoIaJWs/iMIlF30Q8raDAVVhZ99iUcgYKmcY5UarXgx5u
	 Lbx6bzyPzHxz8hNxg5ZCmElfNcvfLoK16JrnxaLFrN/iy+hJBQkMqadbyIobW/538LfI8
	 YwMEc/1L7C7aeHUvr/PrsIEfi2p0Mn2SAX2ANI2vG1kyaCnBYbcD6TCzJCnJ949j7vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=QrC4VdQA;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DBA606A688
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 11:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DBA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=QrC4VdQA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3edaso499744f8f.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 03:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816016; x=1797420816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJQqYCHpKZYeGLCUaLwPwJtxJgVZthuQVD8X4uTLOMo=;
        b=QrC4VdQASVcoUqCgFLpHy1m7yLdriS3kN1RYKg0oT3QeVLwJMQMTYObjw9APvwysLl
         Srzi4qXvn6CRq3NcDeDbVEuXBiEdKcIMGXVWepJ31wI6lXOfXy05XMiWOnHYJLYTu/74
         8aF1GvXWKHfLdgkERiCmWwiGiSo01c8gurRU8psy4Ak552jX0ZKKQISakQhBtlZ0l5An
         tvx0Pa3LIDygESyXJVdSDiEO/5sPpbym6sa8qKI8SpPuIiVcBHRZhZbAYyGQKDnOtDtw
         ogzjMzjxvD6yxNmM86zR4L09fdbP6WLkPKHdt9/p+pf9mCsJujp+jm/7ZUXO4/BOr/W5
         r5hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816016; x=1797420816;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJQqYCHpKZYeGLCUaLwPwJtxJgVZthuQVD8X4uTLOMo=;
        b=hvaJqqvcUJ0gZM+Vz8nQp3IUZWtvdKmtm9h1e27f1M6D1wV7RZSkHgRYW97sM1IFvu
         nMbPPVDcVZBt93R07WNxwFqnE+0B9fMBnBfUWzU5xXnlBl4ACtWBNn0BlxE/ZA/DMndH
         E3zQt335DF22loaMqLXd4XWbbOr66GVjkfUh6RSu4GKuR4Kt4JjcTWSIQpT++eriqd8E
         mmi1PSZj5pMmb6AZLQHrsGrmycWxtTALNVOrYpD8BMWHDHSpTN6YoBdcOnp+v5yyta2t
         eYtz0xUvPpG090ZL6xBCCRQAmhhfHMUvIhbQsCkiCjTpmdH+ldHxshD5sNdWDhssEOxG
         QoxA==
X-Forwarded-Encrypted: i=1; AL+hErHSolHKwToTXcIbBBCLAXRpDGFe5xO/ghPRoIb4FzAklrd+LJwTARJ87iALyjimyovVn4M5se/Cvvh/Tg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFx0pHw/Q7VFy06hV2QJeuuZoZZLm6snFnsGgk4Go3Yrw4Xbm6Y
	zJ0UYGBnk5OyrxxBAj26Hw7l2QFpY5b5KFlMUCcHfOU5H57vRf67zBGX0+u0X49E6Iw=
X-Gm-Gg: AZFdTZcGGZeFNKGuBnfOyDVw50h/8Vz9zYhaCuxgynhQlWXWiZxeaXi6BFsiHeGqUhN
	0u1uw+Zp3YCQGGLZiLBUSLmg/layVh3qpRbCJZsixukXTxORhroDrteXwZt9KjhtJCRsB9587QU
	TikwmLQAaFnw1RhaUZt2m3DShpHohOA1zP5yNlQRBp94XPXVBr/ycy4+CePITG9zgfKPpX7lSQE
	byl7dEGQwbwUsHuGBCP1Xn2EClOptWXdefgzfqaBW6ZLeIFsud/w5jcSt3gxzwdzz2d1+imeWWr
	+r5aZxYMOwR8gBFk1XiXBN445c7eJKG+jRkM7IEFa+l8Kmx2o6Mqk68JdCDlGfo4WENCEREjHY5
	6VuglpqkCmUEep/g1vuWrwKW/e+nRGQxyEqw8wk+Um+lVmhQXIWe+qG/g84Nn+DU6c54qWHcTT5
	dRGCuAMC4IPyOvUT8KdTNntQ/VVzWUB89p1eHAWR9PjhY7lNDdwlaUl927LfpwxMRMcwYl2TDKn
	f5mtFQTYMLB00M/8bYfv+91++vENhdIXrklj3ybKJhumID+WgNcOKiybnb39cE6a8x5OgDCBWmQ
	SZvdFcHNCa3hD3/5VLNB9JgxJdaBEsLumVlcUn0xj6DPXEjpIubC1NOjUCRSNA1HPEeOtvcnqg=
	=
X-Received: by 2002:a05:6000:200c:b0:4a6:4ac6:d94f with SMTP id ffacd0b85a97d-4e0484b817bmr4750339f8f.19.1796816015932;
        Wed, 09 Dec 2026 03:33:35 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:35 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 2/4] drbd: allocate the connection's digests after its net_conf is set
Date: Wed,  9 Dec 2026 12:33:29 +0100
Message-ID: <20261209113331.1837009-3-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drbd_alloc_digest() warns on the connection about a digest algorithm
outside the supported list. When "new-peer" configures such an
algorithm, for example "verify-alg sha224", adm_new_connection() calls
it before the new connection has a net_conf. The connection log prefix
then takes the peer name from a NULL net_conf, and the message comes
out as

  drbd r0 (efault): verify-alg 'sha224' is deprecated ...

instead of naming the peer.

Allocate the digests only after net_conf is assigned. The connection is
not visible to anyone yet at either point, so nothing else changes; on
failure, the connection teardown frees the net_conf as it already does
for every later failure.

Fixes: 5861e91284b4 ("drbd: rework the netlink core for DRBD 9")
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_nl.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 44c29bfb082d..1e879a3f72e1 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -5015,7 +5015,7 @@ static int adm_new_connection(struct drbd_adm_ctx *adm_ctx)
 	unsigned int peer_devices = 0;
 	struct drbd_device *device;
 	struct drbd_peer_device *peer_device;
-	struct drbd_net_conf *new_net_conf = NULL;
+	struct drbd_net_conf *new_net_conf = NULL, *net_conf;
 	struct crypto crypto = { NULL, };
 	struct drbd_connection *connection;
 	enum drbd_ret_code retcode = NO_ERROR;
@@ -5069,10 +5069,6 @@ static int adm_new_connection(struct drbd_adm_ctx *adm_ctx)
 	if (retcode != NO_ERROR)
 		goto unlock_fail_free_connection;
 
-	retcode = alloc_crypto(connection, &crypto, new_net_conf, adm_ctx);
-	if (retcode != NO_ERROR)
-		goto unlock_fail_free_connection;
-
 	((char *)new_net_conf->shared_secret)[SHARED_SECRET_MAX-1] = 0;
 
 	/*
@@ -5092,16 +5088,30 @@ static int adm_new_connection(struct drbd_adm_ctx *adm_ctx)
 	rcu_assign_pointer(transport->net_conf, new_net_conf);
 	connection->fencing_policy = new_net_conf->fencing_policy;
 
+	/*
+	 * Transferred ownership: on failure from here on,
+	 * drbd_destroy_connection() frees the net_conf.
+	 */
+	net_conf = new_net_conf;
+	new_net_conf = NULL;
+
+	/*
+	 * Only now: drbd_alloc_digest() logs on the connection, and the
+	 * connection's log prefix needs its net_conf.
+	 */
+	retcode = alloc_crypto(connection, &crypto, net_conf, adm_ctx);
+	if (retcode != NO_ERROR)
+		goto unlock_fail_free_connection;
+
 	connection->cram_hmac_tfm = crypto.cram_hmac_tfm;
 	connection->integrity_tfm = crypto.integrity_tfm;
 	connection->csums_tfm = crypto.csums_tfm;
 	connection->verify_tfm = crypto.verify_tfm;
 
 	/*
-	 * Transferred ownership: on failure from here on, drbd_unregister_connection()
-	 * frees the crypto and drbd_destroy_connection() the net_conf.
+	 * Transferred ownership: on failure from here on,
+	 * drbd_unregister_connection() frees the crypto.
 	 */
-	new_net_conf = NULL;
 	memset(&crypto, 0, sizeof(crypto));
 
 	idr_for_each_entry(&adm_ctx->resource->devices, device, i) {
-- 
2.56.0

