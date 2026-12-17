Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515288;
	b=44ss+1PqPLKV6351EjEyST+TjfpLU9oMSVJKsVDJIVherIPPNl+3IF16msos3bzE/5TN
	 xo7feGmtcpmFxFatA9q/crWaF++13ihB5jyrXtp4AhqqG9btkCyQTafcwbZ4E0lmgwNUE
	 RU7wiO0mK183fgu3oYD15/CxLn+2+ShVSQWSEbxfSXd++cYv+dyylSEVG0xV3gpqZzyeO
	 K/DSqjyB25up0JtvjXsmbgX4x3/SapRoI+xlrkJj8w1u0bl0LfidQWVBUf2EZnOr9pDbg
	 QPZhA+/7PgaiTq2/T21nVd9cekO/NI1OE/NAybTLzHWe9KF0INOa3xRWr/kN5vwgkkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=Ch7h/M4H6CPEGES5+8f021HbZhK/tJHMzaQ/fZX/gd8=;
	b=XMTaLOTjKw2p3yskjQiF7XJhv7IBI3tIWb7EBEtEXLN4o4aVjVuEoq7Rt2xXbKlMMS7d
	 JcEKIz+WHRW00N/+KPlTLEc6MgtAcKmN9PvNbxWoC6eHEL50+HcYoap5lEJ5wPV7Pgmse
	 us4Wlbnb1WUwoyBt2SMZSJ8bERaxo/mvMhpUYlDCV4Vep+eDP2un3iaPo6NjsbC2FmvUj
	 Rkqy7n2H3s38wlCs2J5qjUvMWDGyvOBEApgf8YAcWvIg3t8nZwsWwwIibd4ydBqUDh+m6
	 4LOU7Lx1fArAAD0uM+Vrz9Z3nrN/AWenJN+W40t26HJd5kvdlVt/adHXqWvBd2MgxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="GMQk/oC7";
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977BF606A323;
	Thu, 17 Dec 2026 13:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 977BF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=GMQk/oC7
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jqsYL54s8z5B1KQ;
	Thu, 17 Dec 2026 21:47:50 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797515270;
	bh=Ch7h/M4H6CPEGES5+8f021HbZhK/tJHMzaQ/fZX/gd8=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=GMQk/oC7Oujyn8oh4BmRdCMz5HRGEfe2lXYkg3oq1ocoWeclB9u0HcG/qwKUaC4AX
	 mHwXIRn1twm54+uXRUoxNljQerx2ockOzUhpV0M2Zal9R6B6zBrJrWDlKeMY8bCjPy
	 0ia704Zh1AHyodRUGZoNyTwYBbCGvpvrFwPHRxuy1PslMk6K4ClBd1Sep7u3wtlVeT
	 14ZwGwBz8M/YFkQeL9avJWIiRMNxjbFZDtnnF2Miop9rohjsoB/viigDVykIFxb4Nq
	 yyJNei+wr14/oDTl4VNi0QUGXfIIxoINrl24EAfJJxcsbberOLM9qOEEob1bXcaUL3
	 ekSuh+G7XPJJg==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl2.zte.com.cn with SMTP id 6BHDljKX042374;
	Thu, 17 Dec 2026 21:47:45 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 17 Dec 2026 21:47:47 +0800 (CST)
X-Zmail-TransId: 2afa6b23e803bda-29602
X-Mailer: Zmail v1.0
Message-ID: <20261217214747544QwIQ_gK0yjn5Qu29N27ER@zte.com.cn>
In-Reply-To: <ayKTzIMKpln-n-dD@fedora-laptop>
References: 202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn,20261215150638636_z2YqVy3AvrARk4IJItSg@zte.com.cn,ayKTzIMKpln-n-dD@fedora-laptop
Date: Thu, 17 Dec 2026 21:47:47 +0800 (CST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <tom.leiming@gmail.com>
Cc: <axboe@kernel.dk>, <linux-block@vger.kernel.org>, <shuah@kernel.org>,
        <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAxLzJdIHVibGs6IGNhbmNlbCBjb21tYW5kcyBsZWZ0IHBlbmRpbmcgZHVyaW5nIHJlY292ZXJ5?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BHDljKX042374
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 17 Dec 2026 21:47:50 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B23E806.000/4jqsYL54s8z5B1KQ

Hi Ming,

> Both are real, I can reproduce them with the test in patch 2.
>
> But they have one cause, the same as the late COMMIT fixed by
> b79225a8965f: QUIESCE_DEV scans while ublk server still owns requests.
> ublk_wait_for_idle_io() should prevent that, and it never waits:
> blk_mq_tagset_busy_iter() only walks started requests, and
> ublk_count_busy_req() only counts the ones which are not started.
>
> So I'd rather fix the wait, instead of manipulating io->flags in
> ->queue_rq() code path, which is too fragile to go.

Thanks for the review and the detailed analysis.

Agreed. I'll fix the wait and cancel from the drained state as you
suggested, instead of touching io->flags in ->queue_rq(), and follow the
rest of your four points. One drain case needs a small refinement for a
committed request still held by a buffer reference; I'll cover it in the
next version.

I'll send the reworked two-patch follow-up shortly.

Thanks,
Shao
