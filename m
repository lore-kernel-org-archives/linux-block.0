Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816018;
	b=W59QgE8Al6AS6VEZbR0O65F+TAny2ITSPauhVJgSQuEA5X9o0R/VtJNrPmCIrBwZv7DQ
	 /L2dmyHXlK9TUsNBPo1XsfHOmIRTXTKXa7932eDVqRcRxUJjY2fgzbY3wmVwTuuLqDq9k
	 o9+P4Je9j3fe0tDUBYPJeg994em4NLj8AvP8KEvsAR2QWmU1NQ3uBS+JcVWF5gm7Y4DtC
	 y3lLPRCwiab5DhaOzFGcyk3WJgL6yV7h/UkAmi9UteXBXHMliSHspf4EMQLleNSrUjpjh
	 rk1MdiuEOY0kSuyiGMNmrwnotelQ82QB/PbpPU/0oPE15HU37CzaHMXgOGFOJ8KoTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hwgU/hc6y+DmhNOSxd2TrMaOwlhKN/sHojKtl1xTLEw=;
	b=hSl6qw3IIHXSgJqo6bgTm8219s25c5V3y+1aCFC78wy80LFBx00XT8Mmv17StTMvVHUw
	 X1LM5AeAv8ojiTnS2SKuR5pDVa2U/gpHz2jBTdIN2AodM14G9f6XoVrsYtLa7p0IGQ7RG
	 8I4oErnLOK82eJLhPUh1fsHipJmhDwM/zJrb5QR3RVijBPsW9mpIUE+qeW87j2WEnuZsc
	 h25ugix2Hnp1KeNfsICiSRiRgJGMotzyOcUnvkrnoHTrrEPV8Awk1Xv+B6Lhp7hfj3wKY
	 HHNyZY+lWowbLB7B9tHwl0KF7dJ4aq43LVEgNfuNf/FzeCjereBe0XY7Ja510m/MdXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=zT38dgVS;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8610D606A6A6
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 11:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8610D606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=zT38dgVS
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so593284f8f.3
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 03:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816017; x=1797420817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hwgU/hc6y+DmhNOSxd2TrMaOwlhKN/sHojKtl1xTLEw=;
        b=zT38dgVS7KVj0LlTFIDjg0qJp1CT3CDZH8A3919/CQ+HIqFPuNUj4lfmpLO2yE8d+e
         78XQxrED9hdbDDL0cxvItlE9KqKJOPRJGN6l3cfZrbOzUrEXM2nD/pzfzlWqx1lBmIJJ
         3YQVpLCuBzQph/tNF+Mu5kP8ZK67jCiVK+aYsAek4R5JAigX8DspZZX2ByCLgIwOgXc9
         h+e0XbOTDY7tdaTqSa74rjplCmAQB0P45exnjkn56rbUNch+2QH86MFLDpg4+8cm6KwK
         aWJUjQGQE3tmSoJtOeZe7wIFpJdTBJrlmb2JT9bEgDotMieP5cTua/uyA8FNNTPwQAJ2
         aJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816017; x=1797420817;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hwgU/hc6y+DmhNOSxd2TrMaOwlhKN/sHojKtl1xTLEw=;
        b=zDYdedCGmaBzdeMLxVL1PCBgEXewPCBqqAMrJ+2MPEN6ODr9An31XDlnXbtLSSXc3u
         CLayE+2jCDv7j4ExtWPkrYQ7n8xxabRVpWHG5oW7CF3Nk/cfXvgQBgejhe46oiOVBrNf
         g5sRdDbInJ4AzflHpPsyD1kivT13RTBKO3JJZxOf/MTDaMyT15U89s7yDbVlWO5EO1/3
         qrmjwqy4lu5FVrSkJCXWpEcys+OKOBts8SrFq7isjmqkCW7iIW5U5R2fo26pQu5f7pdm
         rFJM13tbQwMsxoyeSPtbHGoc+mi8GxtpYXQH0MLQCM8QtZsFWRdFX6K4TskAWr7B4d4G
         dVkg==
X-Forwarded-Encrypted: i=1; AL+hErF2ivlCSqm4VaxERI2kGAsRrnTEuMKdw+eMNr8kOVsJOqp2A92f9Ldrxg/4sb6npNH93NTWbxlzQaNwNg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQF9WLFo+DNkGrAoFjIM7TosjrfMr4SGvC0GuCkRlGyCWnVy8F
	lrhm6IHXcoBmAjYk6ro0hM+l1BPgUx6Q1k/waBa7rbpyHjzcM8FWcXXp+0evvsOJJeM=
X-Gm-Gg: AZFdTZdgH95pQUv4EI1A7RcBtgTve6jL40aISd20zkT+LZ94Gx2kFgJvhIlu1oxXL19
	h15qLhAKkD6hF4mxGjy3KAhB9wdkkunu9/w3cXdi0xScvrGu9GXh4qx5TFUny2hRcNv1rGHfwQS
	X3djvan3bbTxYJq+z0Pr6B/ni6UbDEZ19HInxaAP7gpQgsky0OunBbrQK5Nuj7FIPIAFjomduBF
	+3HAI97iiSZy+s0FF95//FbgWQuFgHeQCRTK4t71aWWVJ9cR2gG9nz/i8w8e8s+TGh7AAcEjVYd
	bzg5aAfbAVmErdkvXf2EOCDhZehA7iRiYbCCC/ZRSRPLNKQoQuK3KXYBDJor/LE2QOZXqeKu8wm
	kAsbTAUjqgvMYXv+SPJELB4I3Dh0LOxi/uvtMS7TV1SbA2D3GgjRFVCQ+aUXC1ZGa4TM9BTknPy
	TtaqOJ09ieeQ57atm+KLY0LftzzHdbCiSDsDzkxLEnccsjMF+PGrMn3SMoEPMywDmS78+VsEknp
	bw0CDopX7MTj1J/PAn8/HTqCm0j/Igulb4eas4jHkOrtKiDd/oxw2IpU9s99aVTLV4JrC0GTLCx
	qnSs1w1lg/nNXV32OL69yd9WD9cpiz0mj0GRR9+tTtxoU4s1mP3ADyKXSDJkwPjVeY9niGjhzA=
	=
X-Received: by 2002:a05:6000:45c7:b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4e048798790mr2853289f8f.17.1796816016874;
        Wed, 09 Dec 2026 03:33:36 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:36 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH 3/4] drbd: don't truncate the divisor in the c-fill-target 0 controller
Date: Wed,  9 Dec 2026 12:33:30 +0100
Message-ID: <20261209113331.1837009-4-christoph.boehmwalder@linbit.com>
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

do_div() takes a 32-bit divisor. duration_ns is capped at
10 * RS_MAKE_REQS_INTV_NS (1s), so duration_ns * 10 reaches 1e10 and
is truncated once a controller cycle lasts longer than ~430ms. The
controller then computes a wrong fill target.

Fix this by using div64_u64().

Fixes: 7ed52b81a220 ("drbd: rework sender for DRBD 9 multi-peer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209114023.KgaWKG5L-lkp@intel.com/
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_sender.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_sender.c b/drivers/block/drbd/drbd_sender.c
index 4c1f53e116e7..23d8a9c05040 100644
--- a/drivers/block/drbd/drbd_sender.c
+++ b/drivers/block/drbd/drbd_sender.c
@@ -946,7 +946,8 @@ static int drbd_rs_controller(struct drbd_peer_device *peer_device, u64 sect_in,
 		} else {
 			u64 tmp = sect_in * pdc->c_delay_target * NSEC_PER_SEC;
 
-			do_div(tmp, (duration_ns * 10));
+			/* duration_ns * 10 can exceed 32 bits: no do_div() */
+			tmp = div64_u64(tmp, duration_ns * 10);
 			want = tmp;
 		}
 	}
-- 
2.56.0

