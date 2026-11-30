Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036707;
	b=CYUk1sAnUY9ho/ECOeac4ZNBeHPd1Wz1+ezDTzrhdpue8D5vF/7zudF51K4UB+lC3++6
	 obrLdW73JlqznLZxas0YXKgC63BMPxVQDPibSK02PBciXcRl8Nzu/yg3rqs2QrTFaO0+K
	 LFpNpVFi2qS30pg1/R+0MG/3gDKVgwX48lJbolPZJR8K9rgQI6tECWZvLcmYrL/R+4Bd6
	 7B7GKPIlKh4xIcs207kwlD2iaVmq/qQcXeEX3+PG0RlIMC7xSPhilUk389muZOncVrHR0
	 ZSxDpPSRX6onkc5fSV8/ti8KdC6wPp4kpKmuzoEw6IassvRGT+VCSTWPGfWqcHIMPyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036707;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GJdlLwYDSA35X0xibJejdNA4J3lPq1AFa7HXoHP+bD4=;
	b=L6ZrUz3MImdDVfhqXAzdiE8Ds+KskCXw8bnHJYS9tP7uGQatsfWMUpfJzKF+RR8cSTAU
	 gsdtrJUnx05cidhn/BkBNXX0k4uCHu+NE6vSHfyFHYjqvcNtnynqC8JYOsVklwB0zQ0HN
	 tWlmtPzMVAhjg3wno3lIGw635sCbTAvDypfYJGCdvYj7Dn+fOXEa7DAxwctgonP4l4D2R
	 bWGMAiUdeKOwr/84dYSd8aDqA24HsdgExpHOXp1timgdf0T33gvMexI6miqq2Y1pCmAWr
	 /KvXRq3UsJN+o2yU0sDbKKV8P5m0Pm2FYEre6S66nhrDmzkaCuVyjXa8VhLGExbYnEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+NCW70M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88139606A686;
	Mon, 30 Nov 2026 11:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+NCW70M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796036707;
	b=F2EazZfE7yehhKyVxaMLE+vQCLbA+eKWKOGLTntmnwZiyLfNc3hXEt0vtrfP+niMUtGc
	 mDl1acebZkIduz8OWDWqgxmtzEGzqF1pLQAlDu/bzTZRUtBdVNkQgqP8ibRlIN5Gvs+NT
	 erFYj5Bhr1JD5Jx0rRrBLmMV/6n9S/iBa2u0vyGXp9LQPFvKx167ZaVuwaYBuX/tgPu3Y
	 54nvCliG7pCVrZafo7z4dxj3yB3gekbMqcPij6o3irxOan7W2UC5ROYvabIHJNVSbirC8
	 fdI88+10JyePCbZ1KjaMXy1KQF3+GqSJ0syAWeC80/QVnHbDjsQxwja0EXV/cSN3Xew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796036707;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GJdlLwYDSA35X0xibJejdNA4J3lPq1AFa7HXoHP+bD4=;
	b=bA7vivi5fdPJw+ZErl4YHwkS6swAAxi6TlKyz87MooJ+OK9PQBZAkPdlwF6h/qGD/uL3
	 bSw8noSNf0dfXmMKTne2fXGQOcQ+6R+JATif6vJ81QxhuylBhjckWYgs+xwrAyfS87grI
	 b6rOtftM62pkD2Z0UPTVwoVSeglxBZuxIQkOgjQ7rOEkA4fCGB+tOXmd9qMV5EaiiBzaW
	 40kvO+W6gbJFp8borVw++SEPwdWxRaoTdJcARAedq88BQG5dAtV+we506nSHtE1U//pTv
	 IxXOkOcimtAT3rF4QSwPhRaUxQ+3VJejKLu4LthxcrYok3rtEQN4qQ+HtsFy0EPALrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 982EE1F00924;
	Mon, 30 Nov 2026 11:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036706;
	bh=GJdlLwYDSA35X0xibJejdNA4J3lPq1AFa7HXoHP+bD4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=R+NCW70MTfeotMDTO305L7Jgt9mt89PhnTiQn/NTPZKeLRXOnQFIDeQA4ZflGiUc0
	 soMRKN6MUN/qUSscPavBMuh7WPgOCY+Etwy9Xit3DdTOOconS13uwjfhzQIhyEBI70
	 FMrdcxLOA3ogzGNTi5+l/yAtWn/VGxpaPIKUwdZGIh868NfKhm3vDNI0V7mp3fDEKM
	 hVdwHs6vSMmEbQa52XEMItSOrS0dmeg99IkDcZUJPOzS93EDtmIy+/StsRbYsgA6e+
	 iR7FKwpIqO33rIWpeX9zmAp+CrQzszVhmCX9oErWyUmymn1zF9ayqKeesOTR6iZyuU
	 m5J+w6pG8CAHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFAFB4E7D3;
	Mon, 30 Nov 2026 11:04:55 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Subject: [PATCH RFC v2 0/2] block: rnull: Fix hole reads and uncached
 discard coverage
Date: Mon, 30 Nov 2026 12:04:46 +0100
Message-Id: <20261130-fix-rnull-memory-backed-correctness-v2-0-250755ece813@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAE5YDWsC/5WOwU7DQAxEf6XyGZdsKFmVExISH8AV9eB1nGYhu
 6nsNAJV+Xc26RdwnNHMvLmBiUYxeNndQGWOFsdcRP2wA+4pnwVjWzTUVd0491RhF39Q83UYMEk
 a9RcD8be0yKOq8JTFDMm3x+euOVDwAmXpolJqG+UTPt7f4HQ37Rq+SmfdX2OBTDAoZe5XK8lEd
 iGWxztv9vsDKtdrtI82Ffh2e3bb7r8ezg5LsHPN0fvGVVy9nhPFYc9jgtOyLH9pHIMeGAEAAA=
 =
X-Change-ID: 20261130-fix-rnull-memory-backed-correctness-a7d95f64ab7e
To: Andreas Hindborg <a.hindborg@kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, linux-block@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036695; l=1534;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=X1fD7TBGLI8TyzzF/Xe2vK1oaFhZOi3CENFvRVqg7NU=;
 b=lMCTKjl5besbZbVtxkCg33621nnn7oE47plY+c62E9n8zmcRu7Jcz11SjhRdVrK65MNY6v5Jx
 ZYdxzBL7ABvCdm1X3Il5UjQmkv2oseN+M+Euy0yNmtolFG2kb2cv62Q
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com

This RFC is based on Andreas Hindborg's rnull-v7.4-rc2 feature
branch at 9c0fceca4feed.

A read that starts in an unwritten backing page can return zeroes
for data in the next page. Stop the zero fill at the backing-page
boundary and look up the next page.

A configfs device can retain its backing storage across a logical
block size change. Track uncached occupancy in 512-byte sectors so
partial discards preserve data outside the discarded range and free
each page when its last occupied sector is discarded.

---
OpenAI Codex assisted with coding and testing.

---
Changes in v2:
- Drop the cached discard stride change from patch 2 after Sashiko
  pointed out the mismatch with cached occupancy tracking. Patch 2
  now addresses uncached discard coverage only.
- v1: https://lore.kernel.org/rust-for-linux/20261130-fix-rnull-memory-backed-correctness-v1-0-ff16977610c0@gmail.com/

---
Peder Bergan (2):
      block: rnull: stop zero-filling at the backing page boundary
      block: rnull: track uncached discard coverage by sector

 drivers/block/rnull/disk_storage.rs      | 40 +++++++++++++++++++++++++-------
 drivers/block/rnull/disk_storage/page.rs | 16 +++++++++++++
 drivers/block/rnull/rnull.rs             | 39 +++++++++++++++++--------------
 3 files changed, 69 insertions(+), 26 deletions(-)
---
base-commit: 9c0fceca4feed5f1056f55abe9c7c70731402776
change-id: 20261130-fix-rnull-memory-backed-correctness-a7d95f64ab7e

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


