Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798497400;
	b=2qRaViA+eIy6O8/TMuv25tuTY7Cpc9++WQuZMl65ccrKmAW4bfXrFSqlmekXspqL0iNx
	 JWo3ncrGM/iaRcCzYmNPdGOocSrKBHXIv6uGjamQvXUW/N6JupyXdROs/NqNLrFMCHWcO
	 FpnvgC7bJ4rrSgJQ0IED8Cx1CqSYxWMWq/8Ato+YLvTujyFISztxkGshw2OBgVzcGBUyx
	 TPrBNm2q1mbdX9vzfec9a4hVn4+4/UN7wLM2+zmSaAL3+JxgeZS9kSOcCXCuc5PZkQOy9
	 Gb6/VkmKYQqA30pAkxvvMzo+wvAZPZwn0FTKqYJLEKAZ65hkwlGW5lOVQ42ezWz1j+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497400;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=l0waJciBL5DxZRlxBcLsIoYGt8BRTaLfCQTp0oi97ps=;
	b=a1aYLXFaH6yHoucwiaft4BfDVIpSWiUMZcFoef1UQm5JpjkYgyIRV2/1y816CiEpvCfl
	 REyroAsHruV5UJm+eUXXaV6BHTFEtS6wL0E17sF8laN4/s7J0QpAcIe5C0+UlKA6j0ci4
	 DyQ/fHY0LTyaGKZE+QwZONeemlX9zup9piwxnztSq6MLxyvtSX5tx2X3JIj3GOL8dz3U7
	 Rx7+cOeTS8bzSox1MScNFwbOvdAMyTSDtZwFeYKttPna6SBxtOlkVJ6rBFgz0Lg9zvMX3
	 Jki3lv00DapZ+xpciQFb/kh0hq5wTdsYdM4/E2myMArfUR5kfZTuRFvF9Zb6qsxLCmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcC5fP4S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69839606A335
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 22:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcC5fP4S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798497400;
	b=u4zMzlipXQ0vdhaa44f188GogNg+J/fUIPCVV1AE9yzEmcPqZkuq0MMqnmIGtQb1uMwI
	 u5rs6eKPj+5SSZKgmQ6jPk8QHIenZBV5NMF8HgcddETpFZhngXZHpfArnF5nKeg8AMctM
	 r3o0KEQ3Q+nFnFBAbQmcLqem8YD3E/9RUlELJzUBYHaSWY1I/gDpKRYtpYvLBMkTnZDP4
	 ZpNyGnovfvbVvh6bF8rzkRfAqAEyKyKzI3LsKVu+bIIARDuRnYvcdf5boqNf9EdBr2jWy
	 4aP2nd0FSqi4XQgEtX9zziCRrwnA+oMpKiexyVDuQ36m1R/6aLqkuu5lYNp92+Lm3kg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798497400;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=l0waJciBL5DxZRlxBcLsIoYGt8BRTaLfCQTp0oi97ps=;
	b=v5FGO8tT5TVINjwWIAMOYGt+FGyUBm5PLWrmKcN1ZLKnmTXiu+rG/93rEfUBufWamMkt
	 zPLtH1sK/C3H5rpcmtzzSt2tQYW/1huUO/zlKxCd3ZuW2+749F+zYmtjZEjgTTZYw72ZK
	 9/oP6Xkj4MKak40nbqAxYfkPM69CoxnDZjg64LpGtIcDudaQ2kApIHLPSZEzJi9zSst0g
	 R8ceTTgu2Hq7BDMRfbgSwjq8/a4pXTAkSxA4RhmZbhwjPWVGXPmddoiTxxlNaMSJX5lyi
	 hs+qGENOxpWPP2HNGMj3DmVJB1Ro05YVycpH8Oiu6rtpECjoLldOJlkVlEflJCpK+sA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC3831F000D9;
	Mon, 28 Dec 2026 22:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497400;
	bh=l0waJciBL5DxZRlxBcLsIoYGt8BRTaLfCQTp0oi97ps=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BcC5fP4SnG3cBZGOtHIy/A2CC2tGZCseSY580kRlnyFkykqd3+wAM5VwGFPzukgez
	 N46AUFdTahH7E1q9kJaMbPAC7iykry83JqbKmJKkjzg2Yk9mcrORX7WIik/ASmqqbc
	 Pp74V1LJust+2PU2wUGttSoHH5BiHRr6SAp+2vyQqcmjFm+C1p+vZr6jlR0x2XYjab
	 NrAX3B2JUt1Ng+u83yGYKsCl8rtRuYC7vrD7KIRVKsSzK+5ZQ1Dvq7FYSmxAEo+MII
	 6SYSKWiXDpeZWTQgHp4ElMRPqXMdHSZqhI3q+9OIZ+nyMSm9Kp2kBDSjicQMfi37OD
	 GH8N4HM2eEeAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C030584BF;
	Mon, 28 Dec 2026 22:36:39 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] null_blk: reduce work under the storage lock
Date: Mon, 28 Dec 2026 23:36:35 +0100
Message-Id: <20261228-submit-null-blk-storage-efficiency-v2-0-23a999e942fa@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAHPkMmsC/5WOwQ6CMBBEf8X07CoUEfHkfxgP7bKVVSimRQIh/
 LstJt49vsnkzczCk2Py4ryZhaOBPXc2gNxuBNbK3gm4CixkIo+pTErwb91yD/bdNKCbJ/i+cyr
 UyBhGJosTKCykzssiI8xFEL0cGR7Xkevty8HyIOyjOTa08gTaKYt1jCLufwuWxh4qQnmK1Zrj4
 rQeHtKo/OvbkEICBtWxKorqdMjM5d4qbnbYteK2LMsHvAB3KxEBAAA=
X-Change-ID: 20261209-submit-null-blk-storage-efficiency-ac72b5973ec5
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>, 
 Christoph Hellwig <hch@infradead.org>, Chung-Wei Lan <zwwe1f@gmail.com>, 
 Bin Luo <luob87709@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798497398; l=1481;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=58PlXuytVxXXKx1PYvXhrp9GPKwuI4VF7UYNpTpr33Q=;
 b=3iRT9vJ+Hxa6IgxgCY/J7vohXvLUEPHvEFhZTM4DWdkoYKZCpHaDcOZXpVT7rWt2Q3fmUu2EP
 My8S0UW6pJyBHA1x/Y63hWj0o0+5oYIOgPLDBBn6cWkBd2sTiXO1auJ
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com

For uncached memory-backed devices with 512-byte logical blocks,
skip holes during discard and copy full backing pages in one go.

In ten paired runs, a sparse 512 MiB discard with six written
sectors took 0.61 ms instead of 3.47 ms, including blkdiscard
startup. A dense 16 MiB discard took 16% less time.

With three 127 KiB writers and a 4 KiB reader at saturation,
patch 2 raised write IOPS by 95% and cut read p99 by 41%
(median paired changes). Single-sector writes took 1.4% longer.
Results with 4 KiB logical blocks or caching varied across runs.

---
Changes in v2:
- Rebase on for-next after the XArray conversion and Chung-Wei
  Lan's fix for unaligned I/O.
- Use xa_for_each_range() for discard. Batch only aligned full
  pages and require all sectors to be valid on read.

I checked unaligned direct I/O, including flush and FUA, with
logical blocks from 512 bytes to 4 KiB.

Link to v1: https://lore.kernel.org/r/20261209-submit-null-blk-storage-efficiency-v1-0-fca6d77d843f@gmail.com

---
Peder Bergan (2):
      null_blk: skip holes in uncached discards
      null_blk: batch uncached I/O to full backing pages

 drivers/block/null_blk/main.c | 69 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 58 insertions(+), 11 deletions(-)
---
base-commit: 8671fbc7b872f0f1c7d3c450b58a0fd61b6c427c
change-id: 20261209-submit-null-blk-storage-efficiency-ac72b5973ec5

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


