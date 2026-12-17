Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523162;
	b=YF8lKJcjstfa1H8cJuUOMsx5i2sazhvICD/mtppzAZau8ipXkl3OYNwtQwjwYKvhdnjk
	 8hXi77m85G8dSRem7+8BKTbm+r207qgcPp1SbnDpa+3HhrwkkA8+FiZyy4ZDHHDIy7tTg
	 dU1FeXfPJUckmy/wJQqi4mc2M0+rCusp8+94sdF/XtjiTWhDFHOOaf7hJ6wkAYFyHdD/a
	 wMOUeUMWN5wFAyLY2c2MXQxYRDAhDYdZA92r3Re1ZiUkHi2/V8nx4VEyVhLOnYOcPuz8q
	 5nTok5kbpmFydXMS0TAZD9sHrZe6CG49IVb8/ewkyHTDLEboX57z/jggvmCXJ11exNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CIioc69P+31mq+zWkpqpJVL5m0EsSrVnh7bK+ycCAeQ=;
	b=Dg5d6TcWBt9QjkqaZpA2SQwxoq9RZs/+/8Z1jV9c6AUroXAVvpL/BigzbH9m2OFPJR12
	 hz1/UvPPBMK5+630gKeu31P2RIwygxcR1zKyUMhtfQnWxephQySCzKVrKXzSFk3dnL6c1
	 mgh0yx10tT6x0/22BPr3BUcxCU83gm2UCYeFWRULXO2MDJKz7rjFLQ13v8s/zUGbeHvBi
	 vGNYnirzR/56HUdCEf2jrf0KwMslW1qiS3L7Ph7fVFzS810uQZ3CAVPJxeGYMQVfgpvjs
	 hohUX8X5YTC8jpp1pjZ8aAJpILVuJcCAuJmiSc1aTnwD6P/lJmj+EV979qCtHR5MS7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCjWHELL;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569BC606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 15:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCjWHELL
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f077d20b47so92265b3a.0
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 07:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523162; x=1798127962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIioc69P+31mq+zWkpqpJVL5m0EsSrVnh7bK+ycCAeQ=;
        b=uCjWHELLfzQXmYqwHNiOhHfdi1fozPvlNF5n0R7iRJzFNWUlVqtnU82yRAtrZ28iu4
         ELQei8qGItbmQR5XhDD0KQ55hwN/nGyuy59WCQ1w0L8/0LOtjXwKV1iJfPKHxyO7eCGA
         uO9koiMSTDu3ishqzJlW+kzXdziBiSeg/5gQufz40Knphfevi03OzNKzGWGE7Hq2hByK
         +AlzTIJVPLUeRxBJT2z+zWeh5trG+zpn2420pqp3cl4rjtcIV8jm/pGtjbwZBzSoVodK
         Vz7QIjdtn9YP+E6A0qDQrQjDUAfu1aTGnR1O7gGp43EwtXTpRJ3gOUFMP0+IGvzq2JmN
         Qudw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523162; x=1798127962;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIioc69P+31mq+zWkpqpJVL5m0EsSrVnh7bK+ycCAeQ=;
        b=rUVmAaNjzbWKRHjBH3b6dYzt0E6Bw2WRqTNDhjdZAZh+Xy7y+ebo9hH2E8ydVcD8rg
         pGCegwK2M8jbhvRGuk3Quya2qdpSH9rEGibHG2snRrsvdrXxIM95CjrBsqauaXR+V+Ru
         JHA3M5qigr6Bul690F6CM5ZDiYCgBCpo3IScl7enGwosGm9Stx9j7FrDFFeFt3Pk5mgM
         kcxGaW1PgZ/TgHJfQfE7XoTfwqF+28tbvP/9q7+S2xFGNeAawxXsXOgGI68v62oGauJ2
         ZalZDoPlpeOmiPQQld0Q0N0QZlhf6U62C/Xf7vpS5wINxiY0tWpQ/DN4zLSHV2bTEVeC
         SNkQ==
X-Gm-Message-State: AB4q+uGyZbj25qpL/W0X2l8jTtwLO/YHhPhUiN1IxW+uUH2MZzpgJ4EP
	Twx0po5mXF1JShT+QEUAM02lUxXe+62RKd6zzfZgr266wDQwQ4ydyyzu
X-Gm-Gg: AZFdTZcdx/tjQWbgnmJ/qVxwadvyu5Gx2iw3YeUKa4IG3f2eY1On0UDezU3FF2yfX9b
	IDSXLnXxuF2BP3CLKdqaQoN1Hwmzs6gqGlk0NhOtUZ4xFNPwE9r/Mev/raTLUeSGUcKr7hHuS2H
	awoYvDlbFPKZ3woYea4I+kh7OiVSNgqr4MWTvstXUkon5ws2D0UyCvvoZENCJ1xiVwu4tDh+4QK
	NNhSmu3tdfDL/B8qK6dvLAJNl1/9IDUySVC4k7P1+vaPRmWqFRr5YCn/K/HHL2wpZQzfTV8prmh
	tvNVS5RoYy5MRqZ4D+rIyylhYICW4/w2r7i9DTs41NhgjGd9qqkMqSQKBGa+ipIg75s1yuQDnQn
	jLi2Uyx1Pp+55P4Ez7apDRMd54pjiN10T2BcD76ujcINjTzeekcyX9/Ak5fQ89aIuMN+kHgcAGG
	TiN2wza/TlDtG6E48fDmoBQJw8MqROJFhkNWuNQ1EEdSvGj9DgrpUbWkOrSOkp5cOVpluqCBRSs
	k0V5+WSWEfiDr+6VbtyhZhB0kVlmqtMK7QyTJm+NK7SoJHy0hqBzdqHQZuCkBUTKAD9jFbQsClf
	c+03WNkfCc8stJEy3hyhcT4LjeVvtvB7Sa3FshRQeTeSoxzwXqU34xBQBfhFdPdaCRhcxGMfK/s
	BpyWfhMSjl1cOsXVvxkTt/9gVwIsOvTs+ij4Q
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b970165039mr2876651a91.4.1797523161478;
        Thu, 17 Dec 2026 07:59:21 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm17500717a91.15.2026.12.17.07.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:59:21 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	Keith Busch <kbusch@kernel.org>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>
Subject: [PATCH blktests 0/3] src/dio-offsets.c: fix false failures in block/042
Date: Thu, 17 Dec 2026 23:58:56 +0800
Message-ID: <20261217155859.403492-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Two checks of block/042 fail on devices where the I/O works, and a
third would:

1. test_max_vector_limits() compares half a logical block at each
   vector, so it runs past vectors shorter than that. block/042 fails
   this way with scsi_debug on arm64 (dma_alignment 63), also with
   sector_size=4096, and with a loop device with direct I/O and
   4096-byte sectors.
2. test_max_vector_limits() expects a write of vectors smaller than
   the virt_boundary to fail, also when each vector is a whole logical
   block. Such a write is valid. block/042 fails this way on nvme-loop
   namespaces backed by brd or a loop device, with "nvme-loop: set
   dma_alignment from the namespace backend" [1].
3. test_invalid_dma_vector_length() reads back with pwritev(), as
   Chaitanya noticed in review [2]. No device reaches that code yet.

Tested on arm64 in a virtme-ng guest, on nvme-7.5 (ea6873f4f014):

- block/042 on scsi_debug with 512 and 4096-byte sectors, and on a
  loop device with direct I/O and --sector-size 4096 on a file on
  ext4: fails before, passes after.
- block/042 on nvme-loop namespaces backed by a file on tmpfs, a file
  on ext4, a loop device with direct I/O, null_blk and brd, and on the
  loop device, null_blk and brd themselves. With [1]: before, the
  namespaces on the loop device and brd fail; after, all pass. Without
  [1], before and after, the namespaces on the file on ext4 and the
  loop device fail with I/O errors and the one on brd with data
  corruption: the series doesn't hide these.
- Each patch builds with gcc and clang with -Wall -Wextra -Wshadow and
  adds no warning.

Claude Code (Claude Opus 5.5, an AI coding assistant) found the first
two while testing [1], wrote these patches and this cover letter, and
ran the tests above. I reviewed them.

[1] https://lore.kernel.org/r/20261217143505.401025-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/ddda3d01-b95e-4798-b21d-a0c526b5b5a8@nvidia.com

Chung-Wei Lan (3):
  src/dio-offsets.c: compare iov_size bytes in test_max_vector_limits()
  src/dio-offsets.c: expect a write of whole-block vectors to succeed
  src/dio-offsets.c: read back with preadv(), not pwritev()

 src/dio-offsets.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)


base-commit: 3b78362fd99ca775730bbb1d575896af94d1dfd9
-- 
2.53.0

