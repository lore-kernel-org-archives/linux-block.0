Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658022;
	b=Qf0eA0VKHCSKNTTYBs8Rr9YgJqcR1d3DxGXW7LdByJWbZwzfeHb54K4IW9IpIgEAcjcb
	 K3p82nA+nsuZHCoN8pyoDVJYAoODMhxXBQ23tyWQWladYjej923urm8Orz9W8mOGfD/nu
	 AJ7PMWoqJs8r/zfAJ0srUT2Y0TjV1wpeCMLxqzqTMNfiASwYN6dij3yGxtICh4zeZkrIb
	 3wOLSo+rcA371IxZC9nEeiZh484wyMJSMOp/4c3RzaxzFoh0T7yDFhO2pVYec14jueDG8
	 I8H59Uk16e1fqQ/KFzR6X/0KNUvsvlr9CbeA26/gC5dZOaZdynRYrhXwD/LaPdLVTMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=zRcC2tsetQCgIgvSWl0FAqZSwum1iMXOEd+3ndnkwZU=;
	b=FC4BF7K1S0C3fP0Mk3nIzncOxDQoURm+cutbd/FY+6O6whK25+pIUqCfM2olyMgmAVt4
	 d32BDCDOyJBvmHV9wkBdJvMZpKX8UeypRpjncqJ7m9zMAPnjziHZPJ1eltQJGDqwOU47t
	 Fui52OUa9l3hNwJpb0/kEVtIzV9qpu1rcEpqF5BYFxjzm47zgT6Fh6/mFr2CTdojcDwG5
	 jAoIXS94zvcfXNfp3ysqaH8d6jmoOhOJd1WyvDF60d6zlcKlpsfZqmevDbNvOxUgnyct5
	 c5pWXFd8IAV++sUJnHGZefaRK8Koa5MuB3rUdOW6VXcJ0eCw5ovon+15y8LGgCV3TjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T0ZUm6kt;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36956606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 15:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36956606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T0ZUm6kt
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38747f42472so5581875eec.0
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 07:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796658020; x=1797262820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zRcC2tsetQCgIgvSWl0FAqZSwum1iMXOEd+3ndnkwZU=;
        b=T0ZUm6ktvg0GqiwHd0WrfBO9fOr3RTKh0CkkgEWwHHF1W0JvKbGYq9T0MxslitkQfN
         TKjbySQH8KxIRsD9eECsesZwIktCPbYIZzrXU1p78h5RskQ39l03HXOyOYELRBbkoD6K
         nf0fD3Xvj75vTv9iLvtFp655Ksfs2OCJ65iVal2fDL/ttNU93C8Y0h1INvnztE+Zw86K
         Lk+3DcC3iz9p5BRrDp5Pibt0KcJjfN48u8wPfhKUnAKT1mJ7NwTBcaSCT9XHwND08afS
         4Ncj9L2JPdPto18+WlNwWLsGsIAHvwKQu1KPy4djEy92XdkMLb0sXlxfGGzIN3W5i6hO
         cF4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658020; x=1797262820;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zRcC2tsetQCgIgvSWl0FAqZSwum1iMXOEd+3ndnkwZU=;
        b=HjkDl5zeDx63q0DbCoID3YJ8Ye+koY+fI9z26uZJjqPMoUzGE4KWrJzSZ7JqDv8617
         uPnrb/qMLJ2khQr/7kPu3n3kVOzzTk4nxZhwVGykJ0yGDxg/vYF5Lb9stZDuJI/f5E4L
         Y0zjbDZHazVleAdiU2xCqeeoItLlEqBHue8GxCl4YGx5d76wrc/LtspiZJPkd3ZcXlMH
         U/pyc8qYkqcCptpCs/kQL6RE0g64RLtRg/eumIJ/ZjKYthODETcL4HQJgqDe1Bg6c9GA
         FSIMyP7ySpZQTHYz2CyCvEWIj9ubZbL/IgbG1YkEU0qyavmGmDy6fhlQ5sIr24kMSOtR
         cZLw==
X-Gm-Message-State: APuU4Z8OS6GlSPY5ezLeMAgPC7laoYeSJP4ZO2Q/n4YLP2ufdAOm7qrF
	7VmlXvIyQoI0EwF6CLFth410EeOo8f7djsEZojVbjfQlodP2vNQw3ZGT6mSe4BmkY1s=
X-Gm-Gg: AZFdTZeefAO8Q1COgBruLLKokUylJn6mAbqb2w090gh09z5YG7iu5nQkrNxd0/wosX7
	OLF9ouTzXuRyhYhW6c1THDeiWIMypDoWeyjSZMZDLcpxCC96GF0hHKHM3ZYYqIlpwpha1LQ/R0n
	Uiv8Hc5LJVX7dYdr09xhxBPiSsmhmWXqv8/UqzIwBMvFgCktp0qHrUKyE2k4RmK2rzuKuuIiIvm
	1TqMjFPzKkIwNoFC0K0lgotsiTIEhvbq0cq17bdGg/7wg2NiiBvHCloBFd8aLSDH4Dn3WutKiUQ
	4fzQlySaRQX2pfBnew3/dEOl4CWqQ6oF+aya4vmW/mejwr9GEAj8D+UKIEgDwxbCME2TNDgAy0+
	ek4sH9ez1lX1NyYjT7buRLCkniuQ16GusHim2wmSR1VBpZGgt4DXXGYZMaiDU3ef8Jpl344lAqL
	hfGCC4old5y12p+lpk0nAcxb43VIk0w/CBsBZy4LD+fspr6Bo7RqGJipWmP8GTkXjr63v5rfxnx
	808VFX3IwhHgX8X02fnYZLZXB98CDDsrmMSDpVPCCPhjYFgC4mVdW99zd0Xzu5WpSvKov0NZmyr
	6O75NteZIwgEbmVi5tw1cyt2XwsV8adCpaZ8up8CbCN9a+BGmRdg52QEPDje4Kfvxafg1A6zMVq
	wTe9OLEbbKgVaTtpJ2OyjgOXa2WyuUgAvdhjVfq3zPGuwsR0ZLRq4Z9uQaD8v9suLB7yAtg==
X-Received: by 2002:a05:7301:6f0b:b0:387:474a:c46c with SMTP id 5a478bee46e88-38752139e7dmr11407480eec.12.1796658019559;
        Mon, 07 Dec 2026 07:40:19 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm43188216eec.12.2026.12.07.07.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:40:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
 Damien Le Moal <dlemoal@kernel.org>, 
 Chaitanya Kulkarni <chaitanyak@nvidia.com>
In-Reply-To: <20261204075018.2176638-1-johannes.thumshirn@wdc.com>
References: <20261204075018.2176638-1-johannes.thumshirn@wdc.com>
Subject: Re: [PATCH] blktrace: zero out blk_io_trace2 pad
Message-Id: <179665801872.95235.139915180976848823.b4-ty@b4>
Date: Mon, 07 Dec 2026 08:40:18 -0700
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


On Fri, 04 Dec 2026 08:50:18 +0100, Johannes Thumshirn wrote:
> In record_blktrace_event2() zero out struct blk_io_trace2::pad, so any
> uninitialized data in it cannot be relayed to user-space.

Applied, thanks!

[1/1] blktrace: zero out blk_io_trace2 pad
      commit: ab753c3ce9533a387f2dfda81ab9c5aedc117233

Best regards,
-- 
Jens Axboe



