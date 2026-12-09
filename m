Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816019;
	b=RDPMips4KuPND8beFLJ1heBa48iZCTzfucUgbdRO5otF6yUNZHoSP648wOqRYlZB689v
	 DaExrrMlwkbttQWa776ErEoYlDqH+zZRwcXnpUaWXInF1yxP5z2bCBNPSGmO6b3O+8rWl
	 aivFJfmdcp1/L9jD0vCs7sR6GC24qThwX4synPB6KhuvonGLScvt4fpk48XsfQIO1Y9+k
	 Q6PBR3I4PL0hs9DOjjXgqmFIvYDvaJYOhfquTLiMh1zrj4f+f0HIRlvSsEDnVUHEBQ7yT
	 N7ybr+By+yhSOqIbIcfuQYq74SVXcOpnPHhuONs6Rw3PyP5cFTsrPw5+9qLJIj8BIuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WLM/VTFsrB/eSPZKrT9db+W8Z34f/q8mctyFI9a0hA8=;
	b=5CiEfzYEU2sgFPYrBPuvWEKNT1jpfWIrW9gX1dI0MAizx7oaOamp+FKk8rJC7tl9hPzL
	 wtLEFij81JuOQLURO0UdYUo0sjIOLFYTUCQcD8Eij8oTSt0VZzBm/2i/hS+00Nbb99b/s
	 vk1bhHkSNfH2l7Z3+0ScX7FLq5AvlmVdq0KoclHSt8uE820iYHFBFNOcvZxPQUHHKRX34
	 NkOfAXSulb2AfsWg64PuUsYRYdN/WTm25m5f381EoN4f2IZxi7puLu/9arQDQ7s0sK47H
	 uNIsYjiE1KRbG48OaL3G4kwY+zLQNYSj7QxhnfvLz/vYR1bB6LneoayQI71GQPRRLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=pezr6sFk;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7574A60A2600
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 11:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7574A60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=pezr6sFk
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso903299f8f.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 03:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816018; x=1797420818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLM/VTFsrB/eSPZKrT9db+W8Z34f/q8mctyFI9a0hA8=;
        b=pezr6sFkCfTCqx5ctH6TRx6IQ11FTaT23mSBUoUszYVMrMJ97XCsE9scJVFjnCXYAK
         6qkd7R+QCTr11Mtu7JIU6Hp6TSvBaMos60l4096tEkHuM6neoUENAntyFUEEH4ZXxLqU
         IBhFX9646XTneZfY5PkFubiT+Mmqk6c3PX2zghnYRf5fTyOJSmTYHnxb96VgL6hKYkdp
         GkZPy3tOb66g83IfaY1l5SXmBH/DfJgcdoXFpkDH5RBQ4jX050SxKMqw0yt4BGaukwrn
         wIAubKnGpwfDMToiGlBzcfCEJ4Y+m52K6NCmYRK5VTeDQ+IO2cWHQySkRhDxD0z8H2Cu
         6nxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816018; x=1797420818;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLM/VTFsrB/eSPZKrT9db+W8Z34f/q8mctyFI9a0hA8=;
        b=ayhlsDNoiRQ94xIGCoSn0lPVDgyrw6PP1bR56ljUiI1MJvYWnWbKVMGQ2U07clAwTX
         IGfDEH4jn+dgRPrhz9clcU7EojYxX1kPDc47LJCm8HCfHnb7Q0iPo2J+8ABar5kjtUX0
         ykDPMhsJC2P0Eqg50ifcpOrUtFCbC08qCSpPdxTunPiXday0fiW8t6HhyAtMwplGyGXO
         Nv5z9EeAUy7bNjuLS/ZFVE3kSCQgc2VG/s3UkxrqRgfhCjTdAqkdYLGDMAS+9IqOxzKN
         kL4LwJgrP8+Ro6t6FZj/MbL9uRBlLZEhDYIQtah/LHQtZL/EBEwvGN8DbrefoYwCo3GZ
         n3KQ==
X-Forwarded-Encrypted: i=1; AL+hErGVRMLqZpUTiiYFfAJJNrMpwLfArYgqGUjBviGCRhK9jxaKtCdi5hq5LO+4zROeGb/hyj7GcyRHXaEvPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqXX6jk8rwUMTCFczhqXltspzg8L3HyZcb68uWX7QgtLbo39dB
	kx3xle8RJ8x+tUbnZsni2sypUw7kcpDWKdywjNdc8n65bSlz46M1P+sc27HQxdcdNi4=
X-Gm-Gg: AZFdTZd74tEVtIJOkqJirwjyKti3lNNPruTa4Jfxdog+YjixS/boO49GQuOt4Jc7AhH
	fs+Dv73jrTA2nWvIvf5csCiWh9+VXizbXrajZB7voquWpJ2n4dSeMPl6aS5qZvtdafu5EbXGkvQ
	Jts5GcIoMuNscT/SAiZTosok2XN82tHtHgTg04awXvzjURnYlkVUo9RBfGCfh/nNw0vBCONW4HH
	hcDBKa2wLIHvBZtnp3Btmp1jigJx4gE2ZYQPw6LGErOvP9xAtnEgZvcEDFdPCy5K9suBz/tGbzJ
	V18kV15eLWl9GX2lGscDlJj3a7odSTqa0p88neYnrDQeAKoA3ZP4lXuiIgtdlzWK0vV4I8NA6G6
	Z5aCmH2pFFihweQM2FvDH+06eSPr2Jy/311cxB9cLjRcScb3VGitKNUVcK19ovKkaRv9dkYyIGf
	dk8w8vEadiVgL+amnfeKRlr4071WC6OeZFbDnsWmq6Zo5tko1SyvmQD58mfiLbob1I412clkg6K
	kfLIOPadL/xOok/ZyU67nrtwsqV66BnAD5fsrscNqNdYtLi4cDx6aMOePpD27ivfnvnMmYl3/Ts
	3VCzlpcOJzECbFTuXpY+BRT9eZnYNCEWeCBQW9M/bhQsZdKV/ZMamEtzgG+FwbSj0Owrvpgo9A=
	=
X-Received: by 2002:a05:6000:3101:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4e03fc973e1mr5391038f8f.3.1796816017858;
        Wed, 09 Dec 2026 03:33:37 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:37 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH 4/4] drbd: pack the trailing union of struct p_twopc_request
Date: Wed,  9 Dec 2026 12:33:31 +0100
Message-ID: <20261209113331.1837009-5-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The union after nodes_to_reach sits at offset 20, but holds 64-bit
members and so keeps an 8-byte alignment: the outer __packed does not
reach into it. Compilers then access primary_nodes, user_size and the
other members as if they were 8-byte aligned. On strict-alignment
architectures that traps; clang warns with -Wunaligned-access.

Fix this by marking the union __packed. The layout does not change:
sizeof is still 36, and all offsets stay.

Fixes: 4b8615812663 ("drbd: extend wire protocol definitions for DRBD 9")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209033830.p8L0Frod-lkp@intel.com/
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_protocol.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_protocol.h b/drivers/block/drbd/drbd_protocol.h
index 390470e130e6..a97012ba3f22 100644
--- a/drivers/block/drbd/drbd_protocol.h
+++ b/drivers/block/drbd/drbd_protocol.h
@@ -673,7 +673,7 @@ struct p_twopc_request {
 				__be64 exposed_size;
 			};
 		};
-	};
+	} __packed;
 } __packed;
 
 #define TWOPC_HAS_FLAGS     0x80000000 /* For packet dissectors */
-- 
2.56.0

