Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820328;
	b=HgEN/97xkVK2kiM0j4AQthSJ6zV9nQmInI4TtFBhwBLW8Jm/SpUyl6K7a6JWhlZy7KD6
	 gXEUCzcicAHfcQPTHify4JRy2v/j6ih17FC7aVk1myYY6A0W/LBVXzNxRgoEeUA4jt+lp
	 WV5rPBT+4zqSvGCJkfx5O9wgWKDaUnCeWUvW3YDK8eUhfq+iyG4r8/oRkHf2ecwT/ayBl
	 xcMjBiEfriXqJjWeeqLTojDaWfdig+Kw72BBDOxdCM+WhjMgM9OPDy8OPbYaRxJpTMr6D
	 tYPUAKcFPRDn9iNyPamj+aPdF3rVlY0Y/P4+RmvF3IFsvdnNdlL1SSTa7Sv4t0mVFQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820328;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jXxIZ16zAE2O4wbjkFaEhz+H8ue3M4BTERralftQx1k=;
	b=kCZC/y9NOhuyEOiiK8tfWh98g/QvbHIspyO2DWb3XtzsiLw2aRSg1wuI5EKRyY8sqTpx
	 nO4n98q5ZfWl1ZZIPQgkCsYDawwi1N5+emPLAzuMALn37LQAsR6ws6rhqZh734IE3uhc4
	 hJUARHBoQO/3n/1pt3HfhqWn4D1a81w6huq7lI8FL1wWWI8kjjPtKIvyih3PLGDy1P584
	 YE9O5u/RL3/rfcmNqsYutPd9XTU2VakLqUoI/+ShoBTt1o0QKnXAmqt8nBLO3YBgolggv
	 2Pk81miG9lgu0X9sQiZEVjwoJU9imc8mRPX0bd2m1ls/ui/n/NRj7TL8eZ8RJ2t3Wnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOJBRHzz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17023606A31D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 12:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOJBRHzz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796820327;
	b=0x45EkbkUzsi7KSZ+vMT7GFq4C34ZWgtng2419hOV5hfpZOa+JNB/SaxZWEYDT+nQqoW
	 3ISCqgScVslHX+gBzEWbA3QTPDGtmP6PPZqwuyMOTZXY/rIKyT7feYaIiknTk2aDzmt+L
	 9j5ECvcwboHtryn/pvoazoVv6EUc8r34SQRgATQIcdSTHpKi1Xn0LF9dyxhp3/1Zz3AmK
	 Xy4OZ/X4OZ4cnHxMqDrRxCkTUv7FZ9j0t7hpEoxeftpHV8abml004qEHb/yJ+DHM8DxMA
	 7bwaHeoF+/9miO+K96+9RW4zWRzL+SG1ADwYPaVUdklWAyhuaTT7W0GBkYSFM7UQ7Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796820327;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jXxIZ16zAE2O4wbjkFaEhz+H8ue3M4BTERralftQx1k=;
	b=dAqAKThYthawjSL/xdbFfWV981UWRkkebXBcuuZVxiqNucJP1fQRudKFhh4l2Nu+1lg5
	 qeM8/0UXqtm9fpZ7ukUREpvEgBpgfa3wuEPej4Y2IMSb8tVCUHISvi7LHust/lEigVYTc
	 EsOTHWmvOgarktdWfFSJY789k8rzc3hca5/6RiClI+hdv8m/yRZZvhr3MATC4cwpXw0+1
	 3NL+WTrA+vmlrEKhp6yMg7iqtXiDImswGCngLh3WIbvDyGuomuZxAoiHnmA5Ww5c/O/Fo
	 h2JR29GahDmttAPlvaj7avilIJFv39k5GjgVT8YDJ9Iku/7+FrIm5++pYE7QQyWo/zg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3BB5F1F0092B;
	Wed,  9 Dec 2026 12:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820327;
	bh=jXxIZ16zAE2O4wbjkFaEhz+H8ue3M4BTERralftQx1k=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=aOJBRHzzth8Zit22PFKDF3+2kt2NgLtJGb4uK1DcBMD25fsy/2r4bZ4ky9RqSgyx0
	 O4qb0hC9cGUfbYRr7iKVbYl2L1z3MT1KzBv73qLuAz8oGVsf+XL8jPHdGqFOReN4kx
	 rh1coizCEGipGETwG8Oby0iUMuvu8ifHRhGmASQ8qVf12aQY11nR6eH8c4jByBAYwE
	 FTnAk2v2TzamMjWaIqEZuzIRbClyEYCi99nZ5lyYALiZUT+6HUCkoCuPAfld8dobgj
	 2FFOB3teyAg91NE1NnbKgoU1e1w253P40f2Iuu4Dq3JWyQk9uHl1I6a1Uuld97ri6E
	 kHsJEEYCegyow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA23551935;
	Wed,  9 Dec 2026 12:45:26 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Subject: [PATCH 0/2] null_blk: reduce work under the storage lock
Date: Wed, 09 Dec 2026 13:45:19 +0100
Message-Id: <20261209-submit-null-blk-storage-efficiency-v1-0-fca6d77d843f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAF9NGWsC/z2NQQ6CMBBFr0Jm7SjU1AavYly041RGsZAWjIZwd
 1tNXL6fn/cWSByFExyrBSI/JckQMjSbCqiz4cool8yganVoVN1imt1DJgxz36Pr75imIdp8Y++
 FhAO90ZJRTrdmz6Qhi8bIXl7fyOn842y5MU3FXB7OJkYXbaCuTAV3/4IfIpqthnX9AH0RzM+uA
 AAA
X-Change-ID: 20261209-submit-null-blk-storage-efficiency-ac72b5973ec5
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>, 
 Christoph Hellwig <hch@infradead.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820326; l=1824;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=HM2lENTMr2wdPxCSS6Wiixg2yFUk/Tv9j55BcBhImSo=;
 b=tuR83hpqnDr8uTlxbhYSVpg77BWNwWyINURvlnTDgYS9GOKJtlR3HNjdOSRje7zNjVQlchn52
 2S/iloVyH5FBmbts2VdvPRcdnyq1mLLkd46vW/WAFNfiIFAAH2jkNZp
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com

Memory-backed null_blk holds the storage lock while it walks holes
in sparse discards and repeatedly looks up the same backing page for
I/O with sub-page logical blocks.

The first patch walks populated radix-tree entries during uncached
discard. The second batches uncached I/O within each backing page.
Both keep the current lock and logical-block validity rules.

I ran six paired comparisons in a four-vCPU x86-64 KVM guest. With
512-byte logical blocks, a sparse 512 MiB discard containing six
occupied sectors took 0.63 ms instead of 3.18 ms, including blkdiscard
startup. A dense 16 MiB discard took 16% less time. With three 127 KiB
writers and a 4 KiB reader at saturation, the series increased write
IOPS by 87.6% and reduced read p99 latency by 38.5%. With 4 KiB logical
blocks, the median changes in warm write IOPS ranged from -2.6% to +0.8%.
In the 32 KiB mixed write test with a strided address layout, read p99
rose 6.4%. Duplicate control runs varied widely in that case.

I based these patches on for-7.5/block. Nilay Vaish's proposed XArray
conversion changes the backing-store API used by the first patch.
I can adapt the discard patch if that series lands first.

https://lore.kernel.org/linux-block/20261126212341.916839-1-nilayvaish@google.com/

---
OpenAI Codex assisted with coding and testing.

---
Peder Bergan (2):
      null_blk: skip holes when discarding uncached backing storage
      null_blk: batch uncached I/O within backing pages

 drivers/block/null_blk/main.c | 122 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 114 insertions(+), 8 deletions(-)
---
base-commit: c47a6596d8be8f6e79418d7fdd37510a1540cfa2
change-id: 20261209-submit-null-blk-storage-efficiency-ac72b5973ec5

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


