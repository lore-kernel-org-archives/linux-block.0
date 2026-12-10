Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915234;
	b=IG/vaIMQXzAFIawB+p5vAtQLsFFPQshVVJZX1oPtEHJvMwF621XC8Tc8skHsC938SiTA
	 0Ni4CogClr35zcx2kxl2QabWKJLFRFqfMeOt6EteovYZuHDVeSKE+vp2wP/5OHpBZRVaE
	 wD2mZU50koexBV+MXTcurpTTeg+lsMHuMU6PM0E1zLPhxvXkhomgxhhn0hP/1WY7vRj9Z
	 7o5GQdgxDBfUqpIevV5s9p6spBKhTB4pAWgqvFq3yurqcHZn5OpKC22YN7C5FlWNTPlXk
	 RlOIqSOiz8rR1k0q72ZYdJ9LEzgMj3OvFTqcQBiBz5a+goItJ57f+8CYyPS8qeLeaag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
	b=d1G/HsaChjI+mPuwktnNYZi9rHGxXv9UW0FZPMIz37JOHpyFH5usCtnjCZmnis/ODiYU
	 QeepES7srfKSYGfp/nzfnirGhcVh3su2+Zaurh6GBgfGf/2RYFUhGU7Cl2/os7PdwDykp
	 6bs4117gdqCYwuBrYaO+6sq1vqSzJKwkXPMiXpWEx05AEvU11y7aaDY5TwTagfIMfkVcI
	 jMiO/cK3Qnuk1OZAZApxhArzrvT+gnIViOcGEGEw8aZQ20D3GRMwfQQpqqII1rEdcdBhK
	 ciE0PwEySeNAwo+2Su9ZvuJnWwLjQ3ClCey8XwWzwudy8QOyyt69eR5TB/n8MNX7ezA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dyu6C1Sp;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57FE606A32F
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dyu6C1Sp
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1858020f8f.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796915232; x=1797520032; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
        b=dyu6C1Spk7NjUJ6Oug4xEqQG71H6Gz2S9f3lmBy7zy9yip/wttLgggBNFBTN7fBbvQ
         L42p9D+x1zbjac02lyVIVawsIyUnzW5ImWeBAwsjB3mv+kxueDo1luDhZFYnZy9XBn1W
         SohWfk6FxMBZhTENxSecRvwyZZjXUN58a7TmIjK7ga9MmPo1N/AXRyBX3BolAvo8DzXh
         rB7L2E35iA/aAeRdYydecPQvAJU/RlqnJG7ua/SE8Z/YvLStLPyCeDFFLa00dIELyfq5
         cIy68OIXaBVQ4friudLMGgjF3TEGJXtLam3yu6FmU+M8s7Rlz65okHF/3m8HqCHqEq9e
         VfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915232; x=1797520032;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tkyf4MunkwTlQsu160Hb1zAPWFEz6EQH83u/894F8vY=;
        b=P0qmrRd1QeJd9ZBUmo/MtU4MsKgOihGm5o0RWeW7Xf6uhXcZOuGQ09VDztz2/okSxy
         JX+2HEq+hcIREN6PNluuNEIhHwQMFv16QZe0gZvXgU+mv9qGVMgLY97h/eEYG5cxBJLf
         ufysifoXKAe8Ln5SKp2n7/WHed5FC3+uJL+d78FNpZv1Oz1ayXMZ5cE+aFc41a0b9ARP
         5O2zkWh4HlO2GjKe5AH6OkusjP+KpBzzIC1chbA9OCDmNtYqWSoFt8PM37JQVO0Jixxm
         msH2gX8gkX6Pm0XostUYoX6TF2b0f04YtHyjIWWVz5KbrZPib2khbRD65MitHtimuSpe
         +bjg==
X-Forwarded-Encrypted: i=1; AL+hErH5h9ozyYpYw9e5AkaH4mldReDWthzSm/1kj1C3bG0nTSXFk+LFAbBvvjUHewpSOQT2ALra+x+rWlxRIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjCz1IZ68oBSu439yu+p5/jqIxtMZgmMTwUWEMLOpYFJV7Fo7a
	C7uWc3C5ia/EWjGcKaS8iiRYz6ORAWiAbm7WT20Nd5rbOgw4bGJvkjfE83HTtATEwMA=
X-Gm-Gg: AZFdTZeTdqNULz1HuVuJR7OijNMfwzSROWYkCLOgirS/j/8qzkvZCV8rxQ7JGDwc2bG
	ERCwU+1unBQI6oq49gXuVPmrrbFd2HsvDpnQHaLsooYbzk7Qb+c0PYgy3zwb9MgXex0ufiURZq0
	St9t4sOcId/cJ1OSvxq2dWPkjjGqfERV9ubzGI/Fau0tQxcEi+xxgIsUN6hm6+nz799YolCI1ku
	3aP/kiiAarjG3FaqW0VU78dsRhr4YsMxoGcIlPYF+Sm68fF1Ewv1BmJmE3IPN0ed3SSkKNLBZEw
	EOGHd7jSvYvqfcFTpN65jT+KdU9q9ZlfrKEOL0oe10mPLGW9KBI9y1r7JLNF8vy/GmB+mJjXO/O
	Yfln4yK92mJNBWlNDCPtYirtq0xf3KW66dkM8fO8lyjP2sv/NaMO5DkijIjJ+lHK/5MEWiw/9EN
	yy3BbNbQv1yZUcWTONznYko5FKSi87q9Y/zZ47nEc2DLZPk3fCYnXhauwQKmn3kMw80uSLfj3Bz
	mKKVjiGb++Co1vcYVeWKI/IvlcF2g8e1M/OAcpRSXL5fmXFnGojRt6XAcs0Bix2sygaGNB3JJMZ
	sxuke1Akv5QZIvl92/vzhbejvU/ot/77clCw+3i2mXw+pgIY5B8e3N8CnEkzc3T2HABm3rJF
X-Received: by 2002:a5d:5d10:0:b0:4d3:7dc9:c2f with SMTP id ffacd0b85a97d-4e04c3f587fmr10394801f8f.42.1796915226497;
        Thu, 10 Dec 2026 07:07:06 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e2b27704a2sm2233440f8f.47.2026.12.10.07.07.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:07:05 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:07:04 +0100
Message-Id: <DNH5AA7PV7KN.2SMIU4H9UJ314@linbit.com>
Cc: <stable@vger.kernel.org>
Subject: Re: [PATCH v2] drbd: reject an out-of-range offset when decoding a
 compressed bitmap
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Yehyeong Lee" <yhlee@isslab.korea.ac.kr>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>, <drbd-dev@lists.linux.dev>,
 <linux-block@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261006141509.521128-1-yhlee@isslab.korea.ac.kr>
In-Reply-To: <20261006141509.521128-1-yhlee@isslab.korea.ac.kr>

On Tue Oct 6, 2026 at 4:15 PM CEST, Yehyeong Lee wrote:
> recv_bm_rle_bits() decodes a run-length-encoded bitmap from the peer and
> accumulates the bit position s across the runs.  The bound was only
> applied where bits are actually set: a clear run advanced s with no check
> at all, so a peer could leave c->bit_offset past the end of the bitmap
> once the bitstream ran out mid-sequence.  receive_bitmap() then carries
> that offset into the next packet, where the plain-bitmap path computes
> c->bm_words - c->word_offset, underflows it, and hands the result to
> drbd_bm_merge_lel(), which only WARN_ON()s an out-of-range word offset
> before reaching bm_word_to_page_idx() and its BUG_ON().
>
> Check each run against the remaining bitmap before advancing s.  A single
> VLI code decodes to a run length of up to about 2^56, so checking after
> the loop would leave s free to move far out of range (and in principle to
> wrap) in the middle of the sequence; bounding every run instead keeps
> s <=3D c->bm_bits as an invariant, which also means c->bm_bits - s cannot
> underflow.  The set-run bound becomes redundant once that holds --
> e >=3D c->bm_bits is exactly rl > c->bm_bits - s -- so drop it rather tha=
n
> leave a check that can no longer fire.
>
> Fixes: b411b3637fa7 ("The DRBD driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Philipp Reisner <philipp.reisner@linbit.com>
> Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

Looks good.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
