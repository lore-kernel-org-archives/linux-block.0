Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263276;
	b=HrU0ntZFkX7QZx0ZPq00MUJ9hLl/Bc+NGFkPpX7EP1iIXcWtyd43mzAdpXPs4CIvAExp
	 uJ9RTk9EyyY6kBIGnTCBnVQ3AX8lcwwwB+eu1fG6GzAaHIRJkPKaE1xA4kQ9ytCi21O7v
	 3Y0dNhndRNnGTjf75KIZAk8yjjdC7moRnHnuQmssoWr/ULM9WZ1kIqj81G5MrjZA4CE+p
	 Yjj2vY32B75c15vIr0XKtIeMeVP8Vdc0kDMtHzmw8uaa9W1oviJsMuQbaLDk1Cw0MsTLk
	 IDS1qejV0NDseDW9GjHeZ5pZDpHCkRlYXZ00cOmvP9I3xMUYIcworOEm7PhVjUf34eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=vy26GoniIFUTMUv4XkBWRK/fwa1tL0v5TNWB4c/7/LE=;
	b=ZYEjxL7pugKep5nsLwTGi3w9YtFUqza5g6jO1bC+nUOy6rwfo1ebVTaizgn3NeM8CSr6
	 8N8F7RLN0nsJHZAat+o2utl3WsUxtGozEZGQ4zoVhTaubus9LCoWc5QjOdpjfGEyblKOr
	 9G1Jy+BBwV4IfNny4udpTrgCGL6lsKViZ7CGkKJ3+dnOXQToHJ6jL5AuwzBOS6F8C4eDH
	 ZSkTuaLEb4a+blbEJCSiMPR5hR1aOVAuzH5N8f0BcawZeq1jeEnK0X+45eU6OTEnn3IWO
	 BcsZKQH5NhGfYKBnnpBuZD0rjMCQM+iDqdHs24yU97PCeKdMCHlWn2SgTtf34PGxk5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=QvOI0O7i;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38939606A32C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38939606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=QvOI0O7i
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXW6QVqzlfl7Y;
	Thu,  3 Dec 2026 02:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263274; x=1798855275; bh=vy26G
	oniIFUTMUv4XkBWRK/fwa1tL0v5TNWB4c/7/LE=; b=QvOI0O7imvx5QKR9LNWc5
	oYvawYzu/YSZ1Ga5m/5V9TLa4TjLazSRCqA4j1BdPuJr21VQe2wxM5TAsAECeYSe
	o4Rh82BvN9jmGWIou7CvkxwTP7RyhB1nHKuD5l5xtolr8NrJyqCxxkpsFo3QRWgo
	p09XjlDW1s/LmbV1ZEPQ1pmyKk1/kM4CLWnEgkEHnHV6WP3wOxVnqk8PgLADgBzS
	pkZFPYjn+h15nbPRsSH7+Pmh2w0bGsvBuSQAqIl3H6eIIMCpAWw3icb0CkYKrcjd
	RZTT9ZRy+xYwNgUJ7Sg7LlfkPO6/bqSemZTiAk1cpZeBHHS3otV9M7OWRLP9Ae9r
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id WVt82n1v6hgv; Thu,  3 Dec 2026 02:01:14 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXV1F6CzlfvqD;
	Thu,  3 Dec 2026 02:01:14 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 36/52] block: Annotate elv_list with LIST_HEAD_GUARDED()
Date: Wed,  2 Dec 2026 17:59:59 -0800
Message-ID: <23d1fd4e0a3bb23bc85816fb3a4037074a3ec6de.1796261587.git.bvanassche@acm.org>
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

All accesses of the global elv_list happen with elv_list_lock held.
Define elv_list using LIST_HEAD_GUARDED() so that Clang's context
analysis can verify that elv_list_lock is held on every access.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/elevator.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/elevator.c b/block/elevator.c
index 75bddc744443..6b54af956ed2 100644
--- a/block/elevator.c
+++ b/block/elevator.c
@@ -46,7 +46,7 @@
 #include "blk-cgroup.h"
=20
 static DEFINE_SPINLOCK(elv_list_lock);
-static LIST_HEAD(elv_list);
+static LIST_HEAD_GUARDED(elv_list, elv_list_lock);
=20
 /*
  * Merge hash stuff.
