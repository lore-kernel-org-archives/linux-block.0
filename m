Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902312;
	b=ThZvOOy40KedsCkLcnwkm9cU54zlT+wxpqTJ/hsNlHCyuuBwF//xvhqc7p+8eEWlsmtx
	 mtswtm1466XRUdaA3iRht9W4mLivLqWYv/lOLn4W+qYSx28Q9v4HYb/ghw2KbP+c2myO8
	 DAVNLCqSVSpZrJ/UAJsFNlqal0sEpgFIFAxlwwxmYqGUB9kHUZ7W3eFkCvfGDDDk77KsH
	 MrNu9LjYmBiXKaBOSHTp6FlwXUQrRDH+vmdWKp3v82Dpltlx34M52VF8kk4Nu0twinRrU
	 WzQlbruOis5UPG0lU1Qa63tEGGdalo5PdOTgQzZ3OYbamuRZIR6lfwjUT4EvNqiVz+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902312;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BkatUXH4Dks/6UVQQskGK7nvpAnv7RczIsO6twglts0=;
	b=KNZciuUXI/U2s5wxtwd0d04GFFi667pbBKCFCrIMXVVlSvZimt2UFW1MvErhvEW2vJ0f
	 hkrASveLgEz6ogEakdFL5H8BQgKHcosTMNmON6BslnxV3IaV0m2TqbegZz57Ig3VGEEOS
	 e49rrC3wYSceyPVz6cQeFjaMBZSWU0b/7PMDKhdDt5mzd9sTcLd+xkWJDvw+R1PAqPDTH
	 78zfYJF9dhoISPD/MyvbA6RGFCctPuaegg26pOdFFk/8c1mx5EU76obpwp+/PdQiBVFCB
	 CECu3MWaX8UG4rLF28uRbdJAfPb8THVCT7UIqFefhjOb/LsI/He5z90nenfMXkR9RDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfXJd2Yf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9124606A327
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 11:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PfXJd2Yf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9041F0092B;
	Thu, 10 Dec 2026 11:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902312;
	bh=BkatUXH4Dks/6UVQQskGK7nvpAnv7RczIsO6twglts0=;
	h=From:Date:Subject:To:Cc;
	b=PfXJd2Yf5LecGIpjnTjwsSHSYLxWNt4ICbLk0MgpRpqKqnJfMUWerVx3ASW/DSMKM
	 jqQLcd4ThOyhs7gtrXZnn+tm68EAYkFTKqqSjsoq+iF/7CH6ScrlvVaoIoL28VX8xN
	 74IIKAjaxV0v0aFI6RF8XL5lEp3ATiCSK5rSggKMK/nhkk9RaAI4/V2YsSEdxSFEou
	 bMf26wR2Hy8zO3zhNnWHh+C0bcqh36OTYCtx9DWSenZp9+CkgYyWBoM5Xg9KrzrICO
	 ZbBojs+N4tImjWR+UGMLpkfryXboItkvGgmq7Q0JLknQWM/cHjNWTcu51pbLRf0zqN
	 srATnxnhjK33A==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Thu, 10 Dec 2026 12:31:41 +0100
Subject: [PATCH] null_blk: do not warn when flushing the cache fails
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-null_blk-cache-flush-warn-v1-1-db091f3ed799@kernel.org>
X-B4-Tracking: v=1; b=H4sIAJ2NGmsC/yXMTQrCMBBA4auUWTuQhlCoVxGR/EzMaIiSaVQov
 bupLr/FeysIVSaB47BCpRcLP0rHeBjAJ1uuhBy6QSs9jVrNWFrOF5fv6K1PhDE3Sfi2tWBwYVb
 GuGhigN4/K0X+/N6n89/S3I38sg9h277n5PYDfQAAAA==
X-Change-ID: 20261209-null_blk-cache-flush-warn-dbd9044bf4fd
To: Jens Axboe <axboe@kernel.dk>, Kyungchan Koh <kkc6196@fb.com>, 
 Shaohua Li <shli@fb.com>
Cc: linux-block@vger.kernel.org, Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1481; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=3XD8oNBFPaRA92IqJrpibnUzdBd1lGB8vPJM6sWTcZ8=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrGo2eYaXm1EGAJ7raKAbflbIp0iUoZtRZ4WA8/
 RdXoj/aNimJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxqNngAKCRD6UCkIqsW9
 0BtyEACE18yUIqeHfZNtfU3MVV6/yJN/IL3nN/Hv08SQI3OV8yw8feujZI2+kGX3Jzt+VmYPFG1
 Ou3OlbltTJta+ATg3BVwNRAA38sjOEO8XTT7xIfvbtHciXOOCoCTDSqxJFbH03XUBMqqDhK78V/
 R2ujpFOW29c2U3HNwyJvfoFRkNOqkNJ8HvEDes0pqFPgspoPYoGXBkdba5H7WMb9/aYucDW7TCd
 G35w/5RGGL71iJhpkh5E/nt3ETE1HlooMr9Db9aNokXcKzkbvhk4wrdmgTWY1pyMey8fPJWhmiD
 CSvM8IZAR8ghOfGHzlDHGN21gwCWmbBEIvD+nPOn1Nl/KA99RLA+h2E4psafBEANxlYfkeOuttm
 6qWEOD4ihNA1jl0NIXECGnKT4lcGZVE1CK+/H7BtCpwX16I1uG8C+mVOgFJ1ZWg50Wj06uCEkZc
 lbNFIWJ6JnJq4eONn9aIEs5L+RqZVNii/RZqAah6OpXFDMSC5VR2YohbqeqQmHhxCCrADDq5bes
 548ep15JpDuA/a6hb2XCu6aaRw27Aes5wqyFumNxd9jjHBIr4j+P1tJ6VlBJOtg6iO7VJzrJdeQ
 JDpDGdRQoKStkBjqrkzng7f4P19m0y4ujikM4z+GQ6B/tOoDhf+Hg8efh1UDE9mU5YEuirLQI4V
 uyVoUikzRCkXfGQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

null_handle_flush() flushes the write cache until it is empty, and then
warns if the cache still holds pages. It also stops flushing when
null_make_cache_space() fails because a page in the data store cannot
be allocated. The cache is not empty in that case, so the warning
triggers.

A failed memory allocation is not a kernel bug, and the flush request
already fails with an error. The warning only adds a splat to the log,
and it makes a system with panic_on_warn set panic.

Only warn about a cache that is not empty when flushing succeeded.

Fixes: deb78b419dfd ("nullb: emulate cache")
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 drivers/block/null_blk/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..c6827a746826 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1242,7 +1242,8 @@ static blk_status_t null_handle_flush(struct nullb *nullb)
 			break;
 	}
 
-	WARN_ON(!radix_tree_empty(&nullb->dev->cache));
+	/* The cache is empty only if flushing did not fail. */
+	WARN_ON(!err && !radix_tree_empty(&nullb->dev->cache));
 	spin_unlock_irq(&nullb->lock);
 	return errno_to_blk_status(err);
 }

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261209-null_blk-cache-flush-warn-dbd9044bf4fd

Best regards,
--  
Andreas Hindborg <a.hindborg@kernel.org>


