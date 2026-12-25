Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228685;
	b=K2loxlhb0HHA6Wsvui0oa+lHsF0qiL83UgNguypfKoEbQLgwSQxRw5Zeuciwi2ghjiT+
	 +90XoJfp83Td3VQjYRZeJiWogBSnGazlFlU5cc+Fayj2mjB66oru6x+lOexZt7EgetiPB
	 RIdR9Jb6M8qEvxWB76vZsGBHpGrYl5uW7rA4Aj9RlO5mlp/Sz2zdewoe+4ZGuVdq3dZP+
	 AAsnGPqU5Qs8/ZfPpYLxHynJhg9sN/j7ptLe3NCR4szPQAlEWe/oSqomtdV9kuweBk2aL
	 MfsmuztfHK907EuCiyLQrKuOnI/FB7aeoQmoC5+jzdPjblR219TUM9MiMZk6OfCxRjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1RHmXfeseM1kwDEXySmv/+NcE/YZ0kPergw2RXcstMc=;
	b=3c8nj1WemTLNMRoM79VqlqOdj9sIi9f04lztccD5ZyK44BAaLRDXv6TfJMaZ9t2feUa8
	 xDzPvOGvUuBsNApMisoB7AoVpNOD+Tcoakjp5dyBuDZSF9knZaPTygkhk5V+ePBGrwEX4
	 Tqln3+4I2SML1r7gwLNC+2j+TUl60Ards0WNMuf3ugxD09rUeahutpv5r2yTLfp4eitpe
	 BhwB6bWMSYSt8Pp2FrXdYpWUYdYs8YF/8v62gT4HEo4jp/rjbESvpEP32emrA3l0GWyva
	 LAHyPclycEQyaeXqnisIKzsKSATGQj4JhfsCejojeiABx2KlnW8TE17LDVC9+3iU68w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewJ85WEf;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F28D606A31A
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 19:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F28D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewJ85WEf
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso1630194a91.2
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 11:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228685; x=1798833485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1RHmXfeseM1kwDEXySmv/+NcE/YZ0kPergw2RXcstMc=;
        b=ewJ85WEfgcXWEYqagaz0o6mL7Y+Ua8gJ2z8A7woCcF7zFg/BJU5EdenYfoTpIJrqSs
         ZzGHFeeHi1r7xDTC8LdUihoCjtXZjLvxD9H2vn7Dc5Dp6PH40Jn2LaCOaErSdKRNX9od
         90ulyRmGxHsEAkwF4mJ5n1/801QcrOSjWp9eDUpawD8xiCKdKSZ7D79l16omVVWnOqum
         4ALzzMFRHBQ7t2+fCuzACZp9gQBnDTUqQQ5/8wQnr3jMzP5C1IHYf6Gh61HQ5S7UsRXt
         stVeKI3apbO5Jddr7WInw7D5zjGYsA7mQVtWu8CGxEpI1qf7C6OZCwONqcS0IIWmkr9M
         7Eag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228685; x=1798833485;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RHmXfeseM1kwDEXySmv/+NcE/YZ0kPergw2RXcstMc=;
        b=sZ3Q10ObwNqS5inOEPY9BK8IYk4U8lwtNpdSDQ+I3ZwpOzUk0vM4U9t+OBJ/m80CrR
         KavfTexLSxNhL9QBj0Jz/w+gacsByl/d4e+5QL/F0j84OyIeFNmHZsUhp6ovrSWaYN9h
         KMbsf0lx0roGlqlR74OLYbHY26C1rMKhdDhnxuNAUlza6zkVCtYL5WU3Me/L17rgrjzy
         isS1FOFpGXIPy0cCEHtnFkKUjOBslXSIWJUl9nGXliTgbwGz0p/ylbX6eIUQoA6u+gQ1
         ekX4DYQgOgWEVagAZ2rKwxTCuXVdwm9XBEn+LH0FmJY+tNLZCw4OTpgETbrKMUSILwiF
         7hJg==
X-Forwarded-Encrypted: i=1; AL+hErGtDmCmwfZU+DFL8WNSQ5fFh95Un5Htqg0aJkr/Vub4Fo0LSmjMT0mOPiKZVbZJ6iL9Dz+jvfOYmxmtJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uESEL5/DYLe7giECpm3JYIFj1Vz/ZrwNm4U7ZWLuV5RYGUZC5cp
	x7Z6sRgzQCdyHssjEjntZdSsQnwZPICde9IIScUAhxAXCpxqeRpX0QTO
X-Gm-Gg: AZFdTZcLtaSCHfL8dCm+r7JNI7fOZQE/SXxB9htxdSYBJiBquVxkiSSF/r8wDdN3K9D
	6TIUf5piB21RtCK/AUDlFHGriDpbpAAlc4AmIcoB0t1nWgwi3Ks+H9rdsQZa01gRcND8EpueWoD
	YWqUF0Vs/h26nmcSrStQHdjoGduccspgOoZCD5z2YudeOnnaVooIlRWm2NCw8StqIn5iEcx8CRY
	xF+vSfuadvmJZGvchfTiGns36vmqBqvUxBwi4IEFwI20p/aXrXDwx7Kq/qOlYekOnuIRrZa+wwH
	W3boZkUWt9mDmQriQQd/JxB0VkavFa+kcrrYRUHf7iDFWzOCjjvEE9sqMdV14mLDBE/YTIGo6X9
	1LsIFtk7eTLkamGaoaWN+qs4L0rdllKEvgpWpL2DbVnjoS8DwJtQJgb3xKSPlB5ovIuXaqpWXTe
	ffWdnibR9+oAq0dNakTNLeIkR4aX9nicXN2CIMHGX6tKLMQyt3V2F9q+NMg0Zv6JLiRqUtDE691
	4p0pmpDzuZR6vjos/Se+ptObe20YPEz+faf/Rotdet9EDYGYE6tMrjro93GYLhlhPNKQ/x1Jvej
	M5leOXqhH2cci5YWMfUiOW8T2H1mxQGE40GSvErFipos70wbbMI1zoOOP/uK9aAkTC0=
X-Received: by 2002:a17:90a:da90:b0:3bc:5228:73cd with SMTP id 98e67ed59e1d1-3bc52287454mr375305a91.41.1798228684542;
        Fri, 25 Dec 2026 11:58:04 -0800 (PST)
Received: from MSI.localdomain ([123.19.162.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm21305087a91.2.2026.12.25.11.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:58:04 -0800 (PST)
From: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Jens Axboe <axboe@kernel.dk>,
	Nick Terrell <terrelln@fb.com>,
	David Sterba <dsterba@suse.com>
Cc: linux-mm@kvack.org,
	linux-block@vger.kernel.org
Subject: [PATCH] zram: update max used pages during recompression
Date: Sat, 26 Dec 2026 02:57:21 +0700
Message-ID: <20261225195722.458980-1-vikingtc4@gmail.com>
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

recompress_slot() allocates and stores a new zsmalloc object before
slot_free() releases the old one, so the zsmalloc pool can temporarily
hold more pages than before.  Unlike the write paths, recompression
does not call update_used_max(), leaving mm_stat's mem_used_max below
the actual peak and, when old and new objects are packed in different
size-class zspages, below the post-recompression mem_used_total.

Call update_used_max() after zs_store() succeeds and before slot_free()
releases the old object.

Steps to reproduce
==================

On virtme-ng with a 4-vCPU, 4-GB VM:

(*) Configure zram0 and write 20 compressible pages:
    # cd /sys/block/zram0
    # echo 1 > reset
    # echo lz4 > comp_algorithm
    # echo "algo=zstd priority=1" > recomp_algorithm
    # echo 16M > disksize
    # head -c 81920 /dev/urandom | base64 -w0 | head -c 81920 > /tmp/in
    # dd if=/tmp/in of=/dev/zram0 bs=4096 count=20 conv=fsync status=none

(*) Reset mem_used_max and trigger recompression:
    # echo 0 > mem_used_max
    # echo "priority=1 max_pages=1" > recompress
    # awk '{print "mem_used_total="$3, "mem_used_max="$5}' mm_stat

Result
======

Expected: mem_used_max >= mem_used_total (110592 >= 106496).
Baseline: mem_used_max <  mem_used_total (81920 < 106496).

| Metric         | Baseline | Patched |
|----------------|---------:|--------:|
| mem_used_total |   106496 |  106496 |
| mem_used_max   |    81920 |  110592 |

Fixes: 84b33bf78889 ("zram: introduce recompress sysfs knob")
Signed-off-by: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>
---
 drivers/block/zram/zram_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 0d585f01e7c2..69a143e8ff6a 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2582,6 +2582,7 @@ static int recompress_slot(struct zram *zram, unsigned long index,
 	if (ret)
 		return ret;
 
+	update_used_max(zram);
 	slot_free(zram, index);
 	zs_rebind_handle(zram->mem_pool, &zram->table[index].handle,
 			 &zram->recomp_handle);
-- 
2.53.0

