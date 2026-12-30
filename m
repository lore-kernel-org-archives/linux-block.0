Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618243;
	b=sK3pOnPhYitfGD4bp4+9gEoqAbCdNtmeaZYPECbWJU+FCs+/MeH60jhE4NXZIdq9mjrv
	 vFckEnoz3nONW0AytrMeX6LpjDLgHvWibblryS05ll610U8MB0Ev0qdusH5rBie02K1dq
	 2py9LMXS0NnQpyvOm5D7C63pCdtOE6qFtwSbknGB6h0gzGV4/Njh4uBqGkaR6KdZ8mkid
	 ASFG8IPPp/Uo4wQBItSglXZLjwZ7OPA4NQuACn1GMlq6Sd8EQqwO2E0PLyTmWNR0P31VH
	 oZiy3Z0gzpPS1XFPmlk0KF31xlxxdUXs12K3PpHGDx8cnwObXD2qWPH7vr+eKiO3g5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618243;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:Message-Id:
	 X-Coremail-Antispam:X-Originating-IP:Date:X-CM-SenderInfo;
	bh=ozwfVW9mK/RiAJKdu2amedaD0dCaNUkpYCmuGwUO6po=;
	b=OCldw6AvXeCO4Eljj6ytZ7w5/lP2yvVaCCfWQhHa3n7ZRG9WomMMWIs1WdX4OC6Vb1P9
	 ioS9w31U9CNZTZXOrtpaFlmdBHutRqZBijTbQME2Ju5Vhi8e9N/vB9MnYD+ukBgIvXUL+
	 ru4AWxheQ5lcGPqglB8DEJHwaki4Fy8/7AsdEUnSV0EnB78eGjJLtBGZyzCJgiA9EtmRr
	 Eh4zyb4HpmMCENoJ7VUoraLlLkEKJc9pBGVjGb8EE9JTCk60tc29wFUzVIhAmC4Z505+C
	 EUQQy+1TfZSSDnS4bdcFra8jTRrzAwrYd58hLyqs1i0k0ZjZxwVutPNpFaBcPRZpdVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fYt8afCr;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6270B606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 08:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6270B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fYt8afCr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Content-Type:MIME-Version:
	Message-Id:Date; bh=ozwfVW9mK/RiAJKdu2amedaD0dCaNUkpYCmuGwUO6po=;
	b=fYt8afCrci2tQucoV6dHeBoP+xty1Adzy7FwND2LioEAPYbDUto57zBJBvbly1
	baQAz5Zw96GiaSPfILwEe8uWO0TvFy5z5QCRRUjahFWry8h2+2dth2+VX+ONx5VJ
	iS0qc7YSCoSsJcCKujKaasz0GozEWN01xz7GUi+Z5Hb7w=
From: Yao Zhang <zhangyaohao@163.com>
To: linux-block@vger.kernel.org, nbd@other.debian.org
Cc: Josef Bacik <josef@toxicpanda.com>, Jens Axboe <axboe@kernel.dk>,
 Prasanna Kumar Kalever <prasanna.kalever@redhat.com>,
 Ming Lei <ming.lei@redhat.com>, Xiubo Li <xiubli@redhat.com>
Subject:
 [PATCH] nbd: Do not compare the backend identifier without a config reference
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wCnA2xbvDRrWi56Sg--.64025S2
Message-Id:<6B34BC5D.4E711A.00008@m16.mail.163.com>
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF18Xw4kWw43Kr4DWr1ftFb_yoW5KFykpF
	s3JFy5KrykGF1fKF4kJ34xuF15Gan7GFZ7Wa97C3WfAryxAFW2vr97KFyFvrZ5G3s7Jw1U
	JFyrW3WrCF17CFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jr73kUUUUU=
Date: Wed, 30 Dec 2026 16:10:06 +0800 (CST)
X-CM-SenderInfo: x2kd0wx1drxtrr6rljoofrz/xtbC7h0uGWs0vF3EfgAA3A

nbd_genl_reconfigure() reads nbd->backend while it holds nbd_index_mutex:
the NULL check, the nla_strcmp() against the request's identifier, and the
dev_err() that prints it. The device reference (refcount_inc_not_zero on
nbd->refs) and the configuration reference (nbd_get_config_unlocked()) are
only taken afterwards.

nbd->backend is allocated in nbd_genl_connect() and freed by
nbd_config_put() when the last configuration reference goes away. That
happens under nbd->config_lock, not under nbd_index_mutex, and it is what
NBD_CMD_DISCONNECT, a failing recv_work or a failing connect end up doing.

So a reconfigure that enters the function just before the last
configuration reference is dropped reads a string that is freed moments
later: use-after-free read in nla_strcmp() and dev_err(). If the field is
re-read after nbd_config_put() stored NULL, nla_strcmp() is called with a
NULL second argument.

Requires CAP_SYS_ADMIN (netlink_capable), so this is a correctness fix.

I could not reproduce it dynamically: the window between the load of the
pointer and the first access to the string is a few instructions, because
kfree(nbd->backend) and nbd->backend =3D NULL are adjacent. Found by
inspection; a PoC that cycles connect/disconnect against reconfigure
requests is available on request.

Move the comparison under config_lock, after the configuration reference
is held. The pointer-only "must specify backend" check stays where it is:
reading the pointer is harmless, only dereferencing it is not.

Fixes: 6497ef8df568 ("nbd: provide a way for userspace processes to identify =
device backends")

Signed-off-by: Yao Zhang <zhangyaohao@163.com>
---
 drivers/block/nbd.c | 31 ++++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index ffce519bf008..e403fbcf4e89 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -2401,21 +2401,10 @@ static int nbd_genl_reconfigure(struct sk_buff *skb, =
struct genl_info *info)
 		pr_err("couldn't find a device at index %d\n", index);
 		return -EINVAL;
 	}
-	if (nbd->backend) {
-		if (info->attrs[NBD_ATTR_BACKEND_IDENTIFIER]) {
-			if (nla_strcmp(info->attrs[NBD_ATTR_BACKEND_IDENTIFIER],
-				       nbd->backend)) {
-				mutex_unlock(&nbd_index_mutex);
-				dev_err(nbd_to_dev(nbd),
-					"backend image doesn't match with %s\n",
-					nbd->backend);
-				return -EINVAL;
-			}
-		} else {
-			mutex_unlock(&nbd_index_mutex);
-			dev_err(nbd_to_dev(nbd), "must specify backend\n");
-			return -EINVAL;
-		}
+	if (nbd->backend && !info->attrs[NBD_ATTR_BACKEND_IDENTIFIER]) {
+		mutex_unlock(&nbd_index_mutex);
+		dev_err(nbd_to_dev(nbd), "must specify backend\n");
+		return -EINVAL;
 	}
 	if (!refcount_inc_not_zero(&nbd->refs)) {
 		mutex_unlock(&nbd_index_mutex);
@@ -2433,6 +2422,18 @@ static int nbd_genl_reconfigure(struct sk_buff *skb, s=
truct genl_info *info)
 	}
=20
 	mutex_lock(&nbd->config_lock);
+	/*
+	 * nbd->backend points into the configuration and is freed by
+	 * nbd_config_put(), which does not take nbd_index_mutex. Only the
+	 * configuration reference taken above keeps the string alive.
+	 */
+	if (nbd->backend &&
+	    nla_strcmp(info->attrs[NBD_ATTR_BACKEND_IDENTIFIER], nbd->backend)) {
+		dev_err(nbd_to_dev(nbd),
+			"backend image doesn't match with %s\n", nbd->backend);
+		ret =3D -EINVAL;
+		goto out;
+	}
 	if (!test_bit(NBD_RT_BOUND, &config->runtime_flags) ||
 	    !nbd->pid) {
 		dev_err(nbd_to_dev(nbd),
--=20
2.47.3

