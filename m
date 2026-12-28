Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466052;
	b=nAtbziUxws+Br0mWAT/l5s4Hqsae5xnaPyqwoZL4y1X5vA9eDWcfS6NZT9dbbJt5LZy9
	 AAsCkjo88F3uZRIj0/JaYkWSIqON2EOzri1rLfIi+f8VRYMvIRZkUieqKhm7qRw1rlxRv
	 8FcAtZaNxAhu3jbEdCP/wE91QtUc+tdf0TNACQgICo+OqTaJZ29jG6ckrGVMg7Rk1Gcbg
	 3qhZ5qZLZK3oQVX1SMFg/lRCRaQ/0OLgOnWrHv1DBqOwMY8WWgofOClYgEU6swftMrZCf
	 oPRAWLA2YRuq0E/Eupg63gbKIYI5tQv+X7B2H9jaeNoIru7c+tVkx5rfpCX6H9EbKXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TBf28hcJFAcdgMSECngljKnRf5yBbLnSdDzzIeyAlek=;
	b=jIkF8RRwk62xrHXUejj6bg5ifzPqjoUv1vbG5I65oZefwJ+2NHdKDPg2W6sTNLnS6XLg
	 R55n/mKHZGfvy+me0oJH7O41WmUWEyg8TgyLm9u5xe80W5NDyr6AEdA7VjiGXOeIw2w9k
	 Is0NyVmRyi9c9vRUAsUMgwJL3OxR5rriN0Zy4oUZzWsOXBEUAU5tNU182Z2uki48mdwZI
	 OUxsqg7fuDNFlSwVLOqi6Kl797+6Kho2aPqoGfE3PxumE7ZhyeV+CJtUdtGgbb3F5FtCL
	 LtqRfwDkcP+b0TZAZpKq+3RKPf8Qgj3JNKk/2KwP9bF5svEiaT3gKfKkHVPE3RLRO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBGpfTP+;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477AF606A682
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477AF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBGpfTP+
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-580417d2c44so3050715b6e.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466051; x=1799070851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBf28hcJFAcdgMSECngljKnRf5yBbLnSdDzzIeyAlek=;
        b=PBGpfTP+QXeJMvYkNE3fmcTll0yOlMl/NyRwqC4BK/Yzy68+SEEkmg8qn7ehdayE8L
         lI1jSwWRdzUCRll6Xa6jyErsn5tyQX409g4hDBao6YRtFG7e0viISColApAdfxSWMkId
         H0tVgbFxxeOIKGO/HmTwEiFscjLiP5oG+p3AJdomjFtirFta9iio12PQf6riH9maESLi
         1rcPYsQ5+h31nGrILRw16gpBQ6xFwhb4DNLSUVGFylSiroa0/uahn0D9NU8v8Ordw7B+
         9ya+YyACS7v6AE52TkwZbxQTw1nzCTl6T2Y85NE1zv5CFL3qdqgfESpEj/Kcslp9zina
         qeEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466051; x=1799070851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TBf28hcJFAcdgMSECngljKnRf5yBbLnSdDzzIeyAlek=;
        b=UDVkVG1tdH0hBK68h1cT/vEAoAi6n8bvJ+mN9zNUyOUejKohDKDaIdQTX82Q1HrQht
         Eg3uUSurxcyQrmoxGJQUfvDqbRubMgzbuxAFs+SMfyCjPpkmk1gbwCrayl6XyjeHQu1l
         J/IhZXQrwXE9BCIE+9H+N+84RQEZm1AK4xgppUjhd4Q2h1c5PLKUW5YMzbtrfdaBNlgk
         3ygqtmfEI7jGdkhyGNop7zBYBjYEkuooxXDT4iqMAjwtYbA3lSE2Yl2PAzEksFlE0NTi
         36NCDW+icW0ic8+VzWKRpX1Gw/AOs6edXbrisPq/Xz+/TEyn0/g7Uui49h1novRnlC1R
         VpJw==
X-Forwarded-Encrypted: i=1; AL+hErHo8ON+e6F4n/L7Q/fbfyOYg+qXJ6dgrpqhQljQ5JNEjkDuqhCC+RYeW4dMcEnE/EszbXoufeDvp+B0nQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFtejDtTwOjLm9/Sa0ITfdNPShwP/EvCX4gRWG/hOvqGwgFmAb
	ZaNORcsytwF0GVFoFN+9PBo3eaO5gXLhvj+ZQAmoupCgFMXa3Gc+hyg5
X-Gm-Gg: AZFdTZdZMK+D4MC0GMYBbQ3HGTtm9SEbpo9WH/uJg7TjuItz0XgC/RiVJamJb0RHXvM
	0YjdZoNSQq+L+8S2JzhATsMbiZCh5P8z99MT2dCS+bv/+aNxBIp7vkLEemejqgJmV5kjWaXhucb
	Qcz89aNEGPpcsyuID+2+IWmcB9KAiZSV8spLQFCpH06O9l4UXm0aaawBFip+aW9vJi27gAHpj4N
	pmnq9CXX9nKZ2PYchOfpGCs7TSu+QsW0ZvwrnvNUD1AylDELbjYZsv0A8tTYmzuXnBDR2VgD1Mt
	iDT7hZ6JK5X3h2B3y49RLjfkz3mtmsgEoh4aZF0VKt+k2HMRYsV4poQVMwNhPy5V8Bbg9Zwh/RJ
	k94KMD5nhtBqbftBN/BzUAHlRHOsQiIH4CLxKFazb9SNkqmHj7G8sRMPW1x3oa2njQK3/ZJ9Igy
	oaZk+KBcEBCQKZLSIbDeLSwajlFjY3Axs9LeotY2YV1ObKM4vUn/uOgk6PtPi61bNMsx2jtd/vU
	X5LF5WS5IdiPQWNh536+YZc+oCpCWbZl4jdvxigJJsECcJjh99aYPakGZFSENJkGpcSjVsIil2v
	gUmZjNJwhyO1Dnss7zrK9lAef220mHLlqmQhCUUjbH9JJHhbr0eII+O0NxtBD/02HLkX/Z3ZGeX
	CShm0+7qles5WScDM0qOu/ct7cDbwuhuu/KA9DQV6RGHbpiiR/rdq0wApTRyOtaeFmehHUL6UUz
	semxvPZURwzp2RlkjgF+RMUL0E7MX+sWa15f+LnJU=
X-Received: by 2002:a05:6808:150a:b0:564:5fe0:dd60 with SMTP id 5614622812f47-589a04966f1mr15946474b6e.9.1798466051267;
        Mon, 28 Dec 2026 05:54:11 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:10 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <ming.lei@redhat.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 07/15] ublk: add helper ublk_check_fetch_buf()
Date: Mon, 28 Dec 2026 21:53:15 +0800
Message-ID: <20261228135323.3014430-8-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

From: Ming Lei <ming.lei@redhat.com>

[ Upstream commit 3446583f81fc3b98dddaac15b37d9c4ff2b569af ]

Add a helper ublk_check_fetch_buf() to validate UBLK_IO_FETCH_REQ's addr.
This doesn't require access to the ublk_io, so it can be done before taking
the ublk_device mutex.

This way also fixes one missing return value of -EINVAL in case of early
failure from ublk_fetch().

[ Ming: adapted: 6.12.y has ublk_support_user_copy() instead of
  ublk_need_map_io(). ]

Fixes: b69b8edfb27d ("ublk: properly serialize all FETCH_REQs")
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
Signed-off-by: Ming Lei <ming.lei@redhat.com>
Link: https://lore.kernel.org/r/20250713143415.2857561-9-ming.lei@redhat.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 584b03588fd6..8a37c405e9f6 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1885,6 +1885,22 @@ static inline void ublk_prep_cancel(struct io_uring_cmd *cmd,
 	smp_wmb();
 }
 
+static int ublk_check_fetch_buf(const struct ublk_queue *ubq, __u64 buf_addr)
+{
+	if (!ublk_support_user_copy(ubq)) {
+		/*
+		 * FETCH_RQ has to provide IO buffer if NEED GET
+		 * DATA is not enabled
+		 */
+		if (!buf_addr && !ublk_need_get_data(ubq))
+			return -EINVAL;
+	} else if (buf_addr) {
+		/* User copy requires addr to be unset */
+		return -EINVAL;
+	}
+	return 0;
+}
+
 static int ublk_fetch(struct io_uring_cmd *cmd, struct ublk_queue *ubq,
 		      struct ublk_io *io, unsigned int tag, __u64 buf_addr,
 		      unsigned int issue_flags)
@@ -1912,19 +1928,6 @@ static int ublk_fetch(struct io_uring_cmd *cmd, struct ublk_queue *ubq,
 
 	WARN_ON_ONCE(io->flags & UBLK_IO_FLAG_OWNED_BY_SRV);
 
-	if (!ublk_support_user_copy(ubq)) {
-		/*
-		 * FETCH_RQ has to provide IO buffer if NEED GET
-		 * DATA is not enabled
-		 */
-		if (!buf_addr && !ublk_need_get_data(ubq))
-			goto out;
-	} else if (buf_addr) {
-		/* User copy requires addr to be unset */
-		ret = -EINVAL;
-		goto out;
-	}
-
 	ublk_prep_cancel(cmd, issue_flags, ubq, tag);
 	ublk_fill_io_cmd(io, cmd, buf_addr);
 	ublk_mark_io_ready(ub, ubq);
@@ -1985,6 +1988,9 @@ static int __ublk_ch_uring_cmd(struct io_uring_cmd *cmd,
 	ret = -EINVAL;
 	switch (_IOC_NR(cmd_op)) {
 	case UBLK_IO_FETCH_REQ:
+		ret = ublk_check_fetch_buf(ubq, ub_cmd->addr);
+		if (ret)
+			goto out;
 		ret = ublk_fetch(cmd, ubq, io, tag, ub_cmd->addr, issue_flags);
 		if (ret)
 			goto out;
-- 
2.56.1

