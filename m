Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998691;
	b=z9UdIL9XAmK32A2IoRgn9cZXSQVHIppzDvzymawQwCwp1mQFL3B4qhFS8WXhPb/9OEu5
	 GgHjSGhX2T41LbhLmCtET24bXu5JbmPj3q/SnQZQPgjR12Fc1okOlikrsMT7xuLJabNZa
	 gno7OJdpd74+QU95QY2ZR1YIZmsAvj52oiRnc1N9nUq2j5FwUg92RMISdkUnIAR3+2pO0
	 g+sp/LoLT5mcp2SxMgx6QcNoJPeAU8SuQ28X/zZea/fGVIlf3Ob3fYaKhOhY4BioImhTq
	 VrdTHzpMUcqHfFx9dWn2nwi7aHtYFobyyCJPxD24Z3p8qLJl+pXoSBaXgXJk7nesXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=xLfDN2RsgLMU8MIzK2zJjOkNwmHRVUTb//1qdewP6gg=;
	b=yQDtTjNWrSo5MMg2/ZhVRsDnoS4Gb0TrfpGzKZ82IPixInjUxkqpjDhnCbJ1e5Z+WmnA
	 jCCb3x9saQdL7rrRT9AzqKkGjB7xmOU6bk0TBbRSOxUu/ExaDUVEydLItvhISWeGrC5s9
	 9QDKhNa5MBrPOgfTiwNxN4+djo7WiPGWC/dg1HBzkmLI8jbw0bt6h6nih4vHZSXWA6teY
	 fubqgcJSxo83sjyuLWaRGIM8k886cvHk0iGBIYpfxmGlG7OWLVpJk2LLbJeHQ6DCE4UlW
	 CEuYfQsw/nK9UfCkFGIJB1GCySMLuXzDLoeSeL3U3/6v8uesRriD6yzIfTkL1qC7OJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f77QWS7F;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFCD606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 04:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AFCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f77QWS7F
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1c00498b961so2391887c88.0
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 20:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797998689; x=1798603489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLfDN2RsgLMU8MIzK2zJjOkNwmHRVUTb//1qdewP6gg=;
        b=f77QWS7FtO84bAFre7tzqL8mZ26tIihVl+OLBrO4Q9X7v6fjyh8Sa5KpjpQbkXnSrY
         sI5x0FptVkI7I4bp9NH+jsO5GV8F5Xb3isEEnM7qChz6bt32kSbscKWh3tkaXHE+RFrB
         24JSYK1ady9qhHOT/eTBs4LyuGVWvH72x+XcEw8hWHjGembjqGammo8nuBFZ4LiSfGiZ
         EDQhL6BynZneImtQpgnIb18kHL28C5jumEqhV9w9JyxswbBrm9gDaTyS+SxMrwL/Hr4X
         g0hzI3jDnYGg+5h2ZPEXtDmCEdNUOY1ydlrmS/LZRmoqVWVWeu1RZ+4aJkvP4UI91lTR
         2A9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998689; x=1798603489;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xLfDN2RsgLMU8MIzK2zJjOkNwmHRVUTb//1qdewP6gg=;
        b=PIwdu1PcEoeqxaFn9Wc8ln6P/D//d/VtQ4jM8Ih91r1zVcafxtch9x8fU8Z3tW8Lzr
         g8UGy99rOOnYJKa26NLYdOILjbRju8YgZz/5QI5MD9IFdlt7JDJDzBIMuEseY5WHhRoQ
         GSc0wGmeKDzoO7l4Pwi1ycYLEsxZy/aZnlAu3MYk37sgfSgcVET3WvV+EUGo6Ie3OCGH
         ZLmiefAWM05Wuuphs/DWgjT9I7tuQ8C7cIMBaNdtXFALLWwBhds4UJSRxCjqdcxIeDjL
         4qKVKcDDxNCenPiuuF7IDNY1mhtTeDMsoHkwWioV4Innx/YohH44SLaJIpkpqVbRk/qA
         U/iw==
X-Gm-Message-State: AB4q+uFfD5w1tT7t2aVTP5Ulp2T8ioVONzdMT3RAgxllL0MG7AcH5qRI
	rjtEozQYC0MgOpnI8+A5gVka+PsJ4geqNZpadGyQSdsPLEzZHEwSL7AMtbOEsITqQAM=
X-Gm-Gg: AZFdTZf6sBdC578ZzfeWk7mVWu/400LdkRBWhMEAtdnoumdHDaVtc7Cg73fAAEhHizE
	yda+aGfsCRZAUIO3dDKVAMAwKvojdBvFJNBTrxF8hrLob8T6dhn5sPLOzc7MRM44PMjVuc3zIuT
	WSCf9SeJyBjt/nG6gY9WAmAA8wRyDMBEVl3c93kOpEzi/0ZJio3KOCso94yqmFAs/j3q1n8DI/T
	2s9z8ZyWRbMbcvnmz2aD5Dd7UkM2MpCVgVQFtphp1wmNvQeB07UJhXA8TQmhc8/lgS2PKI0lyo4
	j6IiXVRuH54Z1wicCHhtCw+91j1xRByuAts/cRLWbOE1Wyfk2+NE2V0SyiFhD9pWSqKm3QAlzjM
	qSF+zMEM28J3ceHsCcxTUip8Pu3EBJmZBa1DSvZTCTRU0r0uiBJv3rVOKqeMMuykrCp2NcoOzrX
	vZFG2Z9fbR/smin8HE3Ub84EZpnuxiJhjzXdIA4gkucKpX5RKXYLYLq8F6i3OPps4Q6SzhLW4ur
	o23lgbssGLlO/4bQ2U8xNWNzjl3yl+W3pURKEr9ZjKzWpGHuAqTWL18PuBZQQkuaxNr4XEzOx0c
	ROINGWn9tymHl2M8qheEB0yTpY9FLXebyS/bS/zDH+JV+9IQtDHFoORzpDxKt8+T14o2Eo6QtPB
	pkbnwtlDmUHep2a0XJ+ZUqFdOKMhrLFGjWKkJF4Ch0E2UuAu91FjrfC71F6gFNAxT1mYcclU+
X-Received: by 2002:a05:7022:28b:10b0:1c3:4d6e:9718 with SMTP id a92af1059eb24-1c9adab888bmr4351819c88.0.1797998689449;
        Tue, 22 Dec 2026 20:04:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm36735063c88.15.2026.12.22.20.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:04:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: yukuai@fygo.io, Haoli Zhang <26031212468@stu.xidian.edu.cn>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 bvanassche@acm.org, lucmiccio@gmail.com, paolo.valente@linaro.org, 
 syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com, 
 25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn
In-Reply-To: <20261220094326.940983-1-26031212468@stu.xidian.edu.cn>
References: <20261220094326.940983-1-26031212468@stu.xidian.edu.cn>
Subject: Re: [PATCH v4] block, bfq: serialize debug stats with scheduler
 lock
Message-Id: <179799868858.30870.6855462026796238306.b4-ty@b4>
Date: Tue, 22 Dec 2026 21:04:48 -0700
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sun, 20 Dec 2026 17:43:26 +0800, Haoli Zhang wrote:
> bfq_insert_request() updates debug statistics after dropping bfqd->lock.
> The request may be dispatched and completed, and bfqq may be freed or moved
> before bfq_update_insert_stats() dereferences it. q->queue_lock does not
> serialize all BFQ state read by the helper: bfqq->entity.parent,
> bfqd->in_service_queue, and the group's state flags are protected by
> bfqd->lock.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block, bfq: serialize debug stats with scheduler lock
      commit: d4f50f42025e42f90c30cae8bbe92d3645335807

Best regards,
-- 
Jens Axboe



