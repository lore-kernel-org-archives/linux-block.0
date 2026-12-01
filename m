Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147820;
	b=kK/cbYZXtBDGyhVoS1jwgzn/Ef3SBvGPIobWE/PleaoojqAm64svZ9bwM4n6cL95S5YX
	 hlHHXVJu6354Pz8F1PVJD9dLqaPjzhVhxtRcZuabNn06AVCyJbSacc9ji6MBoQGQ2Dt5v
	 uqEm0JW6kgJJ5+t9OV+hHgCBrfEg7gqr9cPM2zQw/6kAgWhWh7g7ujygHFlB4BlitkJwm
	 5uBixsR8mpIWxmm5VV02xNLxBPGqK9BnY63WmCK3dNMCN8gx9djzYV/5weJHcbi2hgE8I
	 7CKNSCY5nt9LoUx5Jh4K9K3UEbOKDc9YJb3jHQF8VMXnGaE/C+mlRCcbCMc4a/PwX5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=FTXt41H5Y43qESDXAwxnJNDteifSM0TNYnVNZ6XZ4u8=;
	b=SPRNUK0gJAE28DYElQykedkJSoO6ffYeIH4EGwQXct81smcED2NSWvoYELmMgoGLE5Lb
	 w/tIonCqbEvNIQKPomQC8yZdoE+kJT+r8lHFhfUKwTFC/AeGqOUF7/fDeJGfmJSUJ2cmU
	 sRUaEinzCrpZUXHBM/59YcQjV7fwXR21Gg4BFEDQNaoLArUbku5S+9f1Uf2iSqndK4iQK
	 LsV8rxD2ft1R8cy9XJfdrq+H+plzBiVxdKChHmPNAXj+eJM6E3oqJ7FUVVPrKjYZpsAbr
	 V+D0fSnD8IFgLeihSN741b3QqHLx3LxgpP2Jlax/I5zZGUJ26Wqu5WABQ6wy0Jr//ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="X5RY2G//";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695CB606A31A
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 17:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 695CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=X5RY2G//
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jf7r63JQFzlfvqS;
	Tue,  1 Dec 2026 17:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796147813; x=1798739814; bh=FTXt4
	1H5Y43qESDXAwxnJNDteifSM0TNYnVNZ6XZ4u8=; b=X5RY2G//R7OEtmmkpICUn
	Lil99OcHyE3zp3dJ472/A0Oc5h1Ul6MIhYIvJ7Gc3d5C8HuHr5YnzseuoTy8prwz
	d4NXwTyKLs1dsIjE96TXR602YbIiANlg0X1l/RdRwyU9x9dnxse2/V+Hb5p0yluj
	tVNkxCDhVFwU4BfAgV6T7JHiw9Z1ipMgEo9GL21IlVzvy8Ve4xF7TUKStuAwd7ve
	buwJcIHR2LEOBNlfqXDK34Ppj96RjyTo0zuZu1zNkHrtshXnhL8nDtyUR1V03Rlo
	w6Vgpdfcyr0S1aWUt4PPxUO3xIcXqlZ8X6+RSM14QuG722OXlgeF7MgQtl+3jlnT
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id WZRIN1d4kJGB; Tue,  1 Dec 2026 17:56:53 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jf7r465XtzlfvqM;
	Tue,  1 Dec 2026 17:56:52 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Bart Van Assche <bvanassche@acm.org>,
	Sam Bradshaw <sbradshaw@micron.com>,
	Asai Thambi S P <asamymuthupa@micron.com>
Subject: [PATCH v2 1/3] mtip32xx: initialize svc_wait right after allocating the port
Date: Tue,  1 Dec 2026 09:56:09 -0800
Message-ID: <be9947c9c13f41f9b3a19c25112a5fa7039b685e.1796147092.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796147092.git.bvanassche@acm.org>
References: <cover.1796147092.git.bvanassche@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

mtip_hw_init() initializes port->svc_wait only after it has requested the
interrupt and enabled interrupts on the HBA. The interrupt handler wakes
port->svc_wait, e.g. from mtip_process_errors(), so an interrupt that
arrives in between wakes an uninitialized waitqueue.

Initialize the waitqueue immediately after allocating dd->port, before
anything can reach it.

Fixes: 60ec0eecfa89 ("mtip32xx: updates based on feedback")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/mtip32xx/mtip32xx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/mtip32xx/mtip32xx.c b/drivers/block/mtip32xx/m=
tip32xx.c
index 0d71abbc334e..aa44b13d506b 100644
--- a/drivers/block/mtip32xx/mtip32xx.c
+++ b/drivers/block/mtip32xx/mtip32xx.c
@@ -2726,6 +2726,8 @@ static int mtip_hw_init(struct driver_data *dd)
 	if (!dd->port)
 		return -ENOMEM;
=20
+	init_waitqueue_head(&dd->port->svc_wait);
+
 	/* Continue workqueue setup */
 	for (i =3D 0; i < MTIP_MAX_SLOT_GROUPS; i++)
 		dd->work[i].port =3D dd->port;
@@ -2815,8 +2817,6 @@ static int mtip_hw_init(struct driver_data *dd)
 	writel(readl(dd->mmio + HOST_CTL) | HOST_IRQ_EN,
 					dd->mmio + HOST_CTL);
=20
-	init_waitqueue_head(&dd->port->svc_wait);
-
 	if (test_bit(MTIP_DDF_REMOVE_PENDING_BIT, &dd->dd_flag)) {
 		rv =3D -EFAULT;
 		goto out3;
