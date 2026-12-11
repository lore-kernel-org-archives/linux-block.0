Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000414;
	b=kqzdnViJnkdyGiQQBIx0X4l9sCaLzrmwS4YVc+1c1HPoH1DX2lw0UYz3U5R0PYrkZ5Ky
	 TX+sbARb+uqHGf5W8oHaaXCPE5aMO68nZXgGRssX/tOH79n/qr4NH5m/cAEueGtbLKtXs
	 Nn2YeXkXYlQbU+KT/KB5qLDXRqz9NyllcYKH2DBHEPCV6Je2XhsBgw550N6e2ZuVDkPa4
	 zbG7px/7GgG+5aFM9uuBCyUWzZR+BNnHHK/Scm0HdhyTzW4j9+vRit8fEmzRDHoJF6A1H
	 JvuiuK/C4xb6gAuTScs1DZ3tM8BXiq6CdZdWK9dspCwGrhOK2ic3MhabbhvO3ICxX3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
	b=SZKrYUVWt0DdVVEs+Pp7R8MbFJWuAAE+DmeVLjWzWOOWE0BVMQoemzDccQ0uMYYIGY92
	 laEugPayRnlQhnDrf4pl7PMTMK+w8y3XKwqM/vnhINCiyXU7mVnYONyouj12kfpQca015
	 wSfVQBS5Vd50baVBOtWCu2oWU+iX2eU0qQmLZiQ5tMzf7TWeUO7PyZ0ubvLFYgES7XYwB
	 ujalZ3WTeamPJrrNdzyQPl3DgWRJU2b4OTeeEtZmL9vOe9KI+WSu9JGXNhs9LP1RUTyYG
	 9iDV98EHau7iUlWeCeiJ+28Iwc8I2aMpslB6NvvcrA6GXnFcvSZeMvNYL12xR71IeMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BQ1OuPTg;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78E8606A327
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 14:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78E8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BQ1OuPTg
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so9454715e9.3
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 06:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000412; x=1797605212; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
        b=BQ1OuPTgIzYPaDfAUC2AhcxcMxU9h3F+/BNl3RVrUs5eYkyLJkMHrxe3zOjCHV0OSQ
         2vGMjzG4GK1fPc8otR3ZR9v2ValmLUz2/jyg0cn5wYJIXVr9Lz7db5d1OtqrX7DZAdnN
         181XbOjqbD8xzmHdv7gQcfWapVKilUtwHEGb3ooxL1m47/51NYEaufgpedYb9qNVwQOt
         HnOX4j8yZYqYvfvdDzRK/gX0b/+bJzl8IJbwpRLRPkqZn6HDpoUBbkYbGg1VvUeIMhO5
         RCrUg7Us4MayqlpkzrVNfdCF2SaJCp+m7uJF45jgg+TOqOP0OYsEmyJNOxDIUK++1LJs
         fz0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000412; x=1797605212;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
        b=jUBqvcaYI7ImwX9DBoNS36JBptli5A3EMheVNhtVpK61qSMqkvQXaJ0GcWpePSHNNV
         VX5IDG84+1+L0YqMaKYVnU2VmyG4fOt+6u8U8B0Lvj/oDZ8TNXMoZObG2Qhgwv6tZWs0
         sqqpZ5xP3aI+qKUAD5zQ6cEtfVQxsi8HCSKbJXrJPNgAyx8bmsIAF9IFcvM9AE2T0u2m
         8YH8fe9W+gNf8Kk8XG4+TGqy1YA4Sgw50ooDe+E866knf9z7Pocp2xLQurel0Vhb7tLN
         LPBI+d8w8PsSr6797uVZf0fG9z2/+DJYbHyyH/bnHRy2kkjjTnGNgNH+Z1oPJen9B9ha
         YKsQ==
X-Forwarded-Encrypted: i=1; AL+hErE7ruyRp5Y6YhSPfVQWYfos11Hd81+KeIX4FoftnAWT5UOiPKpTkWQ+1dv1SMI4YwCDmHh9VonP8QgieQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8YySudZmSRjwM2dPTfdTVk8djvt9bUIZReC/kkDpJosHIU4GEP
	wLWfnhybAA+FPoGXQajq/l0WGjkCYi3qBo7+IcmsMiTjlrKzbLU8NJiZ2ikgz/9d7Ok=
X-Gm-Gg: AZFdTZeo2/GfclANefGZv1uHVdzjmghOcQQ3CpZXcJdgMM7zbisdHBPWfU+qhgXFFYY
	z6DDz8dq1UlyNx/ItKzX0fhHxBAd+4aHlRMCpu/6SaaSK7Tf32rwau5SAxgwqm3hv58GCmg2AEm
	YMPSdI+nn3h7Qxl3Bo+F4TvywKsA/UhKhdRGdixo77D6g39ybNBaogJcMRwhI37TvVQjuV5llTw
	dWKD+JxLe59VJB7oKAqwfOzxCqLGP6TZuSCCixZCfMx8J/siSNnRkXfTehLGWZRDOXyuRGD8CW9
	9kzJLX4U7v5Y6JbeSzuIWGQlUdsjO8+ksbfls4jA+5LGi2+iANeCsN4M+6plmh3oQUjOIqhKKL3
	0a6161s3Du5A/5LqOMXFQzu7q9gKqeVRMVLjDSgRaJxhitj7iY+cQivTubS1PaypO2YTH7nnWVj
	Jr2kcxw4ip/v/F+Kkw9IwlshCnx9pE9aKWV4CVSsc++Lrv3U9czmUmYsgUyqKaVWw0OVjKbW4d2
	f2/h7XEyv+3h7IDsJmDl9L3Gfyqnp0Lr1TrRoiy0SmtTYUKCzzFI1J0OHqQAKGneq8Jjfs8etPz
	P+8XHzIsDi1qzvHMwWxp6/wYSCWrq1GY1K9XmLkyJsPaD9KKnTs1D9hYBuP6wIbf1gpokJWAGTK
	V4tMobcb3CLHC
X-Received: by 2002:a05:600c:1da2:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc277f0b4dmr62287815e9.0.1797000412307;
        Fri, 11 Dec 2026 06:46:52 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:51 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 0/5] DRBD fixes for 7.5
Date: Fri, 11 Dec 2026 15:46:50 +0100
Message-Id: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avIrBtoJC27SrTInGo2FgoRhHdPW
 r7F/y9kTsIZRvVC4luynLGCGgXrscSdUUI16FZb0tSi7zAkH7BHg4QDGeqCtc6tHmpzJd7k+X/
 TXMoHkYsJn18AAAA=
X-Change-ID: 20261210-b4-drbd-7-5-1-81514d6699cb
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh, 
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>, 
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
X-Mailer: b4 0.14.3

Hi Jens,

here are some old DRBD fixes from the list that were never reviewed
and/or applied, collected into a single series.
They fix the in-tree (8.4) driver and are based on for-7.5/block.

These will conflict with the DRBD 9 series currently in for-next.
In each case the resolution is to take the for-next version.
The next revision of the DRBD 9 series will be based on a tree
that contains these patches, so the conflicts will go away then.

---
Bin Luo (1):
      drbd: shut down remaining device timers on teardown

Linmao Li (1):
      drbd: reject out-of-range sizes when draining data

Weiming Shi (1):
      drbd: keep discarded packet size unsigned

Wentao Liang (1):
      drbd: Fix double put_ldev in receive_SyncParam on fifo_alloc failure

Yehyeong Lee (1):
      drbd: reject an out-of-range offset when decoding a compressed bitmap

 drivers/block/drbd/drbd_main.c     |  2 ++
 drivers/block/drbd/drbd_nl.c       | 10 ++++++++++
 drivers/block/drbd/drbd_receiver.c | 25 ++++++++++++++++++-------
 3 files changed, 30 insertions(+), 7 deletions(-)
---
base-commit: 107866d58005cc114a17d67e10131c1ca3461479
change-id: 20261210-b4-drbd-7-5-1-81514d6699cb

Best regards,
-- 
Christoph Böhmwalder <christoph.boehmwalder@linbit.com>

