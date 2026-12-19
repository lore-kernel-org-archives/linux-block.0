Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702291;
	b=VDy+udUKauvlyYnonf+RVaXdGoFZCGd37FD1D+0tBTCc/2I7WKNNAcgD6BzJid1P/w7X
	 JXaPQFpgsixhwonIY3gtts9W8RFykbSxekdSky2TWRZpuamUJpE0pckhHF0S28kwABrY6
	 5WnHG8Yzl8kt+6KJCYaHMyYk58DcciN6SFnqC0ABfAx0feVJCIZIgENDX9FDZHkdDAhLn
	 d8QoEADRibhrAm0v7uo0HZnlHWzJ9r25Te103dJVz7l8kppxL6zxHBH0eklIeqqHc6MDh
	 l+LZFxfjVkDEjorUxpwtZu92GGkj8MHYbmh2roE643gjBcwI/5naLhCKQG3qGXHh1Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hz4AaG5ZJXibaI4oTaJeK42bXabvUVRwDVY25NpYS10=;
	b=Ust7adf8CDwqywMHOaguO9XcJeE3iN+krBAmbi/bSisjSog8WjxPQTFr+jHNIreXiQo3
	 oDVeDf64G5Ix22Jul6WF2EmU0QrQa600p1jq9b13nrKWs1GM9vPUHt4sJu/8MDQUvliXt
	 YjxQV8O6mAZeSuHzBtuABbpeWmmlaFIY0v3+1iLsCIH2yz0ULZGNzFDlRx/qimlIQSrlV
	 0e0Wtj7rmDaZ1/2DOP8hazEXfp8FoaKxbVnm3Kzv9+JkjZKpFXHpCiT6K57+hUx2QXEQe
	 FC91g/wAWeVO2aGtI4ZMZUBcWrCtXaEPqAM28nKw+1girWefkA2D9XflxpuwYNqXj9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DN28ZViS;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FB1606A332
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 17:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FB1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DN28ZViS
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ace304021eso29340101fa.2
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 09:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702289; x=1798307089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hz4AaG5ZJXibaI4oTaJeK42bXabvUVRwDVY25NpYS10=;
        b=DN28ZViSP8QXJwKV9aF0sCH1EQ5vFcIY8yQulYrCgG7Mqkj+yqbDnPN42cOnXrn+l6
         lQZfLQwSK9debwGCtX+3APWY2Emzg/idB5/aDpjG5OlJPUQLk2/Bvc03PXXl8ajsz6sk
         e6cWotCOhNLoPb9SvFyPOTdzIPvmL6npcjlA2PBm8XS8UwVjMd1JJ7nBMhLNsJbekozx
         jS56kuZgDiT3+q8Y3gw0thJJ/LgG0IbPPceX7/b15hk3Z36Zw7hfDZT54NzGuHQjRHVI
         I4Eh3Y5/anlILDCVB7NsbookGHwUAKyVs+ppDo935/gm5RnifdLhnW50ttgWkg5CcWOo
         SwIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702289; x=1798307089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hz4AaG5ZJXibaI4oTaJeK42bXabvUVRwDVY25NpYS10=;
        b=qd2ONBPsNx7KeIAGLDeym92misacyNw7Y4bCvAMbXHpFlplK5aT5k4s0j/zuCOiX9m
         vPC8ZkNpZKOrvCpEJgPHxLiUpg6CKewvFgK7p6JlhpOaXnacE5CxYj0zmWqvRfXXylMQ
         QKzrODYu/g3qrutnKOysIZea9iexDjaMN8WKbv8KwEG/Tl6yEjjCc/heZ47phckfMOHI
         NtPN3IUnwh5g0+GhB3xQE+Le1Xie5DLbEIiUgdiTOVlNv3sCgAxx5WcOTURWY1an9gWM
         CmRWJRC5VNWsFGCCNiY1JKdwlsuPZl09NyQZpFoZT8onpHQh6X50Ps8rJVf0ofHDQFAF
         k7ag==
X-Forwarded-Encrypted: i=1; AL+hErEyQuLBbWAccFCl11wPXQ7G9TwTfid/eN36KpAaG6ny1Um+mtGKneRTIPzqfwpGM5MoODzv9RdTrTt0rw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/ncSrChrCimw39HMN8w3JHaFdPPCbmPO0/n6nes5Sji8/o3qG
	P5sRfWOa/6c8/QKrycqCkWgdyIRmn+Xgg4spJ52W1DrKnlWNAoIwsr2P
X-Gm-Gg: AZFdTZc2T6Q72l8Af4lfknBm4Zs1hGixlGWcK+sXjicV5L29iLjyOBcD5cctR62vcBC
	oEwwkXOXcuUWYs93OpQFWABFOsAib3byh2rnyE8AaNrnij3Z3RWTyciVPpHgcU04QD3GeFGGRJb
	bfIHnurZ8KETdCb2ELcduRQbe9+8LgoCHvHlT52rAPm6I2udsxzCVMycWACXRohoqqu/zXPaAeO
	WY+vmEer98RExr9GV0Me9Jdf4RlOaXuClSLtXn6ODyqkXPXsrH1oMzC6CoBY5P7qSqjbU9LQT4v
	5ajNayakFxOW/nAaz6ie53k10Z4dnnW/dHjTJjCQQB7Vb/2EdGZVwbOkzMR21Tp32urZZ8IlUWU
	5xhPzkEHVNRwllv2knzwpg1+pnM/f6B6YfAA2BJyGjBeHCpAZbliM4n69n+9JKUPWJfQpyT7xM+
	BZnbqPGRsoesci7MN9RAKOMggtvOm197qbmZoza3z6Qin+/dFMsd+L5WXdIUZKOwbOUAF9BIUWB
	oaiNbDVGDAjsp7WJRp8Tu4MH7cHDYLH8U6FskiQo97OtYD7ottjvZn27pD1HdZnUXawtN/5q1+u
	TlDlZZ6jTKFRNG51yi92zk6aRWuF7MCPz7iGLtaln+k/POQ=
X-Received: by 2002:a05:651c:a0c2:20b0:3b0:cab:5379 with SMTP id 38308e7fff4ca-3be733d1090mr2897071fa.17.1797702288449;
        Sat, 19 Dec 2026 09:44:48 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b753c28sm6340071fa.28.2026.12.19.09.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:44:48 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com,
	dongsheng.yang@linux.dev
Cc: ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH 1/2] rbd: validate NotifyMessage before decoding notify_op and client id
Date: Sat, 19 Dec 2026 17:40:31 +0000
Message-Id: <20261219174032.61962-2-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219174032.61962-1-01alidoosti@gmail.com>
References: <20261219174032.61962-1-01alidoosti@gmail.com>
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

rbd_watch_cb() starts decoding the notify payload with
ceph_start_decoding() and then reads the notify op, as well as the
16-byte client id for v2+ messages in rbd_handle_acquired_lock(),
rbd_handle_released_lock() and rbd_handle_request_lock(), without
consulting struct_len.

ceph_start_decoding() guarantees only that struct_len bytes are
available, so a truncated NotifyMessage -- say a 6-byte payload with
struct_len set to 0 -- makes rbd_watch_cb() read up to 4 bytes and
the lock notify handlers up to 16 bytes past the end of the validated
data.  When the payload happens to end at the end of the message
front, this is a read past the front allocation.

Check struct_len before decoding, as the other ceph_start_decoding()
users already do.

Fixes: ed95b21a4b0a ("rbd: support for exclusive-lock feature")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Doosti <01alidoosti@gmail.com>
---
 drivers/block/rbd.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 54892ea50548..5c0be4eb9e78 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -4440,6 +4440,18 @@ static void rbd_watch_cb(void *arg, u64 notify_id, u64 cookie,
 			return;
 		}
 
+		/*
+		 * struct_v 1 carries just the notify op, while struct_v 2+
+		 * also carries the client id.
+		 */
+		if (len < sizeof(notify_op) ||
+		    (struct_v >= 2 &&
+		     len < sizeof(notify_op) + 2 * sizeof(u64))) {
+			rbd_warn(rbd_dev, "malformed NotifyMessage: v%u len %u",
+				 struct_v, len);
+			return;
+		}
+
 		notify_op = ceph_decode_32(&p);
 	} else {
 		/* legacy notification for header updates */
-- 
2.34.1

