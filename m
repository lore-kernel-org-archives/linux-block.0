Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569350;
	b=pyZnHkBwprBzvr6ZC8gh6XTT9xLEPt5nqqTr6VuuazIwZCf0bD77C87kaUiddwTsKPVz
	 xnAdTRRbXcD7O05AbESpnTMUDBfbpUgKhPN/7EV/rDiHQjippNwQiJlTX9rlNHi9q219E
	 um4yHvZeBLh2DFO7FpvfB7jzFg6jsMD4tu7L91/X/R1osVv4FLXplInMSuP3z2V1jcyiz
	 hMaE9mRLnJkvUqhHMi8bK9g5Ke7gbnBGlYl2VY7scm0RtZP21Ea6hTU40BNHmuOyhiArx
	 STqoACRUpKUxqbxHNXXQRQ6HpmKl/aQyVB2mksyS9d2mZtll7I49LaTAe0IE0gcyaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uXKPO7HB5ARFCWoc8tSF7FZ2oG3qqWBj5cmPPfa99SE=;
	b=KzeWtZA8vH41HmBhowrDEu8i+7wPBghY5gsiI1iWTV1sT03bP3gsZ6QxlP9l53FxUjdN
	 oBfQGnhUxQqM4NVY0elKwx0gVEEtrUcbz04xrhnwe8xtzGrQjM4UL3EFk7nXix4zjahkr
	 bYmOrsED93UpXUb16mXI1q31i4WigTiZnpemFGP2GuqImcB4IiAPcphNTqtphg5N9OZlS
	 K4IiNcOarKfUT8+C6AvGRLGJfIX50D8EXaSyecAH6HJGLK4ZaFCd/e4nDApRXng7W/Wk4
	 RBrMVz1CMAbXSTLOIiuXNV4nP1Wcx1TSP0fwiuCoOFF2Zdht4NyntVSamyOuq24Am2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yr5nAUtM;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357F6606A31F
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 15:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yr5nAUtM
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so3274383c88.0
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 07:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569349; x=1797174149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uXKPO7HB5ARFCWoc8tSF7FZ2oG3qqWBj5cmPPfa99SE=;
        b=yr5nAUtMbN3m9K7HJlfItOpaYEnntLF9BtcKe/Pj07VLgcm/UCoz0eNBosGV7hT5oC
         TXh0uyH6TANWcThY/UoKX9P8QTmjGsKMHLtuYT+IzCh8YtPQQoRRN7tlSOzWU0czVDPf
         dfvO+iup6QAGlnVDvVTmXWwTyDcWtOBQ29FSu9rk6k4lxo2OwFR4Gugnp072YSio0qAc
         k8PMIGOpuBi4ww+dYR+ORXqof0hzr59Ah2VpWYxZrYLIp3RcW9GPHVLDZ4CJOmgo9KuT
         hhYY04wKiH/yYSWv71Wfx9N/3xh/G5e9J0rKf+eSs5MIVHHu7QmFwGARe+a96EbmXNTv
         3jYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569349; x=1797174149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uXKPO7HB5ARFCWoc8tSF7FZ2oG3qqWBj5cmPPfa99SE=;
        b=O+iipLckuwFZjl+UFNtA3Z+KHl/07WAnC0qo4NSFQEaZohhaYiAbg6Wx4Zs8XWPU1C
         li3s9f7bLMC8CzhVXLc7vQ+TaNV0s4ZGGyZIx0Nz/5rOCunv7bixzJP9XR1XvJZqG5qe
         UQjAVAaUh7PNX/DzKz1wLU7JxugQHqcU9VxAwu5WOcNpTcjy8HlzuBkrODQHgcUo66A6
         kfR0+4JHxKGoGCh6fAixkkIfk3bRYsZFbx80nh3au0Zd3rQnSsll+31JKp+RI+iwzFGZ
         0/4uSq5TGBhCPuzL04Qt+hinDJ/BJJmUG1ikfvRzdjsaTJ4BMO9UQdiB8+ukkbl+GAfy
         4CDQ==
X-Forwarded-Encrypted: i=1; AL+hErFn8vxf+g/pM2WrfNv2otc1HRE01r0sV9sgV540YZZpNNGM0iRAJhKO6BcqVpARE+e7TNikhRyC67t1Nw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HR4nob7ta6PAwwLX1gE6hQvkDEHUiVAqtXD0j5IEti/qUyhqt
	kFeK7YtbIm9wYJF7MOaloueNrVpmAvM58DXa3ZAjrPsWwr+unqKNrrHEdFK+wA==
X-Gm-Gg: AZFdTZecBfmPu4339IKJi5UsciARir1tiNUo3XMn86jbCJgkkF1nTgfeis0I4Y168JU
	JWeb0ZXaVDb6AIgpeAJoPK3zBc8yWJZKqa7pCypzcx/yqiubg9va0bqMwROaK+1mbO3B3ZAQGf0
	v90qTpk4uJVXzrPcSU3D2rFWhju6OGtaUqeSJPYlV6tb91jSyv+7Xh7rv5zVC86AysanTKBf281
	bOz0Kjo25YZuU6MIg20tRYCsSrA/K3RblPLuA68WptgFLmc+vGV0K1KagdySlYtGNoRzHeP8z4r
	KTrC4kfWEMhRLbdfrcCxu32hvFxmwNcUeyRW10P8wCbn/mVx4OkS0BHl12mxJfpMPdEg8s8LUl4
	Uav6P+FOc+p21k3nbVy8Y4wE5d7IywoRJJhq3VKhGEzXrUdtS9IVWJwah9/d7ea5WRZJRPPQVtl
	vQ3D+2+Q5KPRJ732fVQ5oaqLb0VpDOx/wiHGGqyGCG5olPUG55pwSzp+n88cbTFk4ITysWqtyRK
	ErvFgeND13TuMOaeU2goCQgv0PZA+XCwmDDvSxvyhpVNnWwCsDoycMtPvcZNrjoOcAESgIEYrY2
	kE/b6P4G9JKxGlxfjZkuFC9u9ZSV1yNN+IsBAS1VVBTgCqsGFMvIJQPX1v8BgKRHBePN4hBbveG
	DDHPAO6XeK4wE+rd4gFmZ70+CRZuaml5R6MCmqIHShL37HkqSZbluhHTB
X-Received: by 2002:a05:701a:c9c1:10b0:183:3c2a:ae8 with SMTP id a92af1059eb24-1b5d711f40fmr7497762c88.41.1796569349034;
        Sun, 06 Dec 2026 07:02:29 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm24651879c88.10.2026.12.06.07.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:02:28 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: Gui-Dong Han <hanguidong02@gmail.com>,
	cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>
Subject: [PATCH v2] blk-cgroup: document benign race between use_delay and delay_nsec
Date: Sun,  6 Dec 2026 23:02:22 +0800
Message-Id: <20261206150222.1382977-1-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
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

blkcg_set_delay() sets use_delay before updating delay_nsec and without
memory barriers against blkcg_maybe_throttle_blkg(). Document that
observing the two fields out of sync is harmless because throttling is
approximate.

Link: https://lore.kernel.org/442deed128ab064df56fd74a4100b8f5@kernel.org
Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
v2:
- Document the benign race in a comment instead of reordering and adding
  barriers, as suggested by Tejun Heo.

v1: https://lore.kernel.org/20261130133403.3789095-1-hanguidong02@gmail.com

 block/blk-cgroup.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index 1fd60cb4157c..d01c460d439c 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -441,6 +441,10 @@ static inline void blkcg_set_delay(struct blkcg_gq *blkg, u64 delay)
 	if (!old && atomic_try_cmpxchg(&blkg->use_delay, &old, -1))
 		blkcg_inc_congestion_count(blkg->blkcg);
 
+	/*
+	 * Readers can see use_delay and delay_nsec out of sync, which is
+	 * harmless as throttling is approximate.
+	 */
 	atomic64_set(&blkg->delay_nsec, delay);
 }
 

base-commit: 28a23309c8e40d651faf4cc3cc9b71458a11b987
-- 
2.34.1

