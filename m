Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263281;
	b=Jcpxq1MLFCtiHmy5/akl1Cdm80Puwu3IKr6QA3+g44KZ/YX+w4GsgZFMccyuTJglGcER
	 P08Oz+Xn5rOAenA4gh7JsTxVIrEE3VR//aZ0aRpSxhLjfNaGQXjBK5iDjvvrRQE48rdVK
	 cCE+taloj7DHd3HI9a6dFrc4Eu9ZLMe6XUncwmKRr4r7hedkakeVRSoEyrn7NKTuPSSWA
	 NnoiJlcH9wwK2Lp6adEc1FfDiBRyrt8kt+zx6HbBTAKN+IF50dSyLkaz+oYNX5WB6Noo7
	 StsW1I3vDhUtw/AY/CRy8IUvE/pTbPaIRGcFfgPsLkn8G1KShyFHRkraog1/ejxzbPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=YipR92gMoFCGfwyiZezVx9ubRHF/3zC7o9bOa65R3ys=;
	b=PZYmUXLXyOxJVwtqAvdto7qkgw5M9twPkU8lXN0g9ZaG7qKTlmbFO5a9syhcMK5sKyqp
	 AcMrxEYHoCVWHjfUD/6y1JP0sXQq+jqjQdA+edgDOSk04vtpUXDVJW+hDhqFXe+equCqb
	 /SzvP30wM/DuVh40wvB9DYgCLZH1EHBxqk1D7ucmovYsldKmeLEybh2RpIzSEgbpmsOmd
	 AfFikyKVC92Cq6ui/FHWGOLO/YdcLdPVYRios/N+KY+A3geLtxxtkHKDSzBpGMz/Xntr6
	 uE7CV00YpNGdbLTQO9WVwq8WljbhmH6AezpmJTU45F/dL7e7mGzqEVZiEoJ0CL6liGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FroLq3eZ;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B95606A333
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B95606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FroLq3eZ
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXc1Twwzlfl5Y;
	Thu,  3 Dec 2026 02:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263278; x=1798855279; bh=YipR9
	2gMoFCGfwyiZezVx9ubRHF/3zC7o9bOa65R3ys=; b=FroLq3eZsjO/bFa/CNLTX
	si2e5jXKXiaKc7s8HZGIuprDz+AK/hHBbkFQDWgXHwuqo9/nVAQQZeczfbO4PNUZ
	ktBr0hfTOj2jTN8PQzOvxda+hwHx+I7d9gCSQ4c+/dkmKl4wirE7JpdhpnCi8+bK
	UKlzTE+Yb8quABbGgOGs7/6syfNBLW7o9CO6n7hM+94LWoxT5diJ4kCK0KzGhcx2
	z6+xsVRhIYh5YsSJT7+kVG8925Q3D+vQLtywDJen/zjaLFQBNqkUYdnWSvoi7hq6
	kqdgbGN9h4SDhbPxWIgFO/PGv6NvKMnvyLWSsMjuvKEme7vj9waGW41EoUVnREjC
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id gmcfKaZFgbYm; Thu,  3 Dec 2026 02:01:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXZ1dC0zlfl6R;
	Thu,  3 Dec 2026 02:01:18 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 43/52] block: Annotate the disk_events list with LIST_HEAD_GUARDED()
Date: Wed,  2 Dec 2026 18:00:06 -0800
Message-ID: <0d0bd43f93a5364028af19903ec9811a77a9d550.1796261587.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796261587.git.bvanassche@acm.org>
References: <cover.1796261587.git.bvanassche@acm.org>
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

All accesses of the global disk_events list happen with
disk_events_mutex held. Define this list with LIST_HEAD_GUARDED() such
that Clang's context analysis verifies that disk_events_mutex is held
when the list is accessed.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/disk-events.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/disk-events.c b/block/disk-events.c
index 074731ecc3d2..ce31d62f6bbc 100644
--- a/block/disk-events.c
+++ b/block/disk-events.c
@@ -33,7 +33,7 @@ static char *disk_uevents[] =3D {
=20
 /* list of all disk_events */
 static DEFINE_MUTEX(disk_events_mutex);
-static LIST_HEAD(disk_events);
+static LIST_HEAD_GUARDED(disk_events, disk_events_mutex);
=20
 /* disable in-kernel polling by default */
 static unsigned long disk_events_dfl_poll_msecs;
