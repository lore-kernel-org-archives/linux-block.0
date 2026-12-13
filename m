Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797174542;
	b=UMRZ8UJokDa00OXzzTPaTNBoB/5mVda5M81VamuCzOcrvjzdZWRG/OoXWkZr3wioak/2
	 cj+kNiqg2pKecoVFW4fDjOhwLiEMfiwYrXf4n55SZ6emkTrr9wVzL3Y0ReoIUH/xujKnJ
	 fPkt9SCvuQzVZTe5gj8x2eMJqkW90vX2Kti21nEcWr+Q0uJubezrJMsbw49MElOqnNccY
	 JD+yVt85dE2tD9tNnbu+ngW/WxFupVfywSQAhueU47NRvlCUzE+Lpw/VuC9HabFk55jJr
	 vs+jVdWdyOzYCsDNcuc3DjMslxsAw3Ct2FA8WhotrZRhR2ymb7aBKg23eJRVbWh5Hbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=h9ZB8SRp6yg3Y8C+ZrFWMVT5VFwZuyoNQ3VkeO4rVAQ=;
	b=ucJrwTlQ7Gfuhasu+uMGjzFK4qdQCE8wm0j3OpyV0+hUd5K4Z03xFAzyKzfkor9a7B47
	 5ssmd0W7stlXgG9B5WWbX0GvnnGE1ziLgdo0OtzXGf6NN/HOEsQq4D3jqy/877QbpwLLj
	 RqL24gDlHlHtFatQUMYurZjZ0mr5sz5DJoDUneS1/qSeDHJXVNGUHZWZjOcdrYyyCr3pM
	 luK9xQVoYhKIW/yeKlJRNU/jhhFvKr4Lr9y6NvHsBWUZ/prqbfqjhtQaD15e9XZ3FWqaH
	 z1AcZVtmeQOoRxpQbLgw1+n7GnhwoFaAOWPCB6CozxxTSYzmet6YitoAht1NC6zR+gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=KeBmT3n1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E188606A329
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 15:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E188606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=KeBmT3n1
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b51871c5c4so14648507b3.1
        for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 07:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797174541; cv=none;
        d=google.com; s=arc-20260327;
        b=Q2MbUMq7uD6Kan6piLgCIsNP+HLH+qG4o/pP5HN1CgCUvd8cXi5JZBu7dnNikI+pnx
         DdzTLb2H/o+z6YqEJfgDRdm3Hncd4/1QcqaTeaTsmMdDGMemgMukFr+fSXUT7nvAjIp5
         T21dzi2QzSHNNy7yfr8nXddxDkGYQLRxJdheE2rp0r1wT4fC9PTwMy3fOj0BNMh/GLAi
         3fAyUwP2Ny/Sej2axQBW/CCcBAKMkNpwpov/f2QIuYLdmDgCKLBK5jVvX2BEss8gUi73
         bkxqMuvNLTZ9BzTGiYzXAc/mxw5jpFs60kbUMYzM7gWRfLK2KX1wd3E2qgCh3a0KOq4b
         EBJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=h9ZB8SRp6yg3Y8C+ZrFWMVT5VFwZuyoNQ3VkeO4rVAQ=;
        fh=kXfbq5pXddP1b2UoY4DNpZJCa+6539kp0Ok6haB93vU=;
        b=CaNaeAGfgP9ypnwD4+ydLpddah0a3Ni5QNrI0fFrpoHZW1yDxi2nj/m/1F/LP8ubyJ
         4W7UFz9AMpBZZlL1gZuOGWw7wQObmdVyKdpN9/Y3F5kVHBGlAzi1QFv9GA3Modj6t0LF
         ASJLLBXIrRk45uYHaFpdeOiMCrlDLDGMHTlv1D/rD1W7+w+muHtUiYsNyQ924qECQIPI
         Vt/Uf1dhDwSlcfJAK70wdMNNoYsY/uR61uTtkhRwQiZq7fUZMoMNfGEi86GiucApSPj3
         VbqshYWlSEzy9BJQAf/gDFBzA3W0Fpxr7uek6B7lEQNRtBFtO7Ie9cUsAjpOnxcC/nNI
         RwwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797174541; x=1797779341; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h9ZB8SRp6yg3Y8C+ZrFWMVT5VFwZuyoNQ3VkeO4rVAQ=;
        b=KeBmT3n1XIkH0C8KM27wzfXOCrct4UbL5zInhpZ0sjTxfPYWYZczgcelDJYRNsPU3e
         HjHarxjPVR8MCXXau6OARu9qmc270dXB2xng/A69A/ZeHGNAw21LHrE1UjSV7W6nH3aC
         VCMN0ffrGGB9ap02+jwHreMOhgk/FGaLrtDBA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174541; x=1797779341;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h9ZB8SRp6yg3Y8C+ZrFWMVT5VFwZuyoNQ3VkeO4rVAQ=;
        b=y4NZDN1KYdPvYjylBAdvOSC+CoVxVuwv3LxHCGt6Bv+o//u6k+lKP2DnHE9BtDNuQG
         2MfCmcS92S0RV9Y0W2KsXij5ybGzBPycojYF+l5xMUdRjlyep9Ki9cPjqJb4Ul4whAUU
         rbRgDM2M1UJIszh08uSXSwIAV8SWyOOUDsdgnBX+Gs3IT9y16EzzvG/23Q+11STS3yZd
         F1cxIpGzdwdsl8iWBTH0ykzYmUuAYgjre+LhrkRxRDR6CfgsXz7sopB7G2MnUqjEl+F+
         Cm4BHkptZ+WkCbwFQs85cJuUfZ4StpCH2JxcZSXXGLiyBLpILYGTK3JmUd3vI4Whb/w0
         fBSQ==
X-Forwarded-Encrypted: i=1; AL+hErHtvhFjZhFx/4HUqmZFJ0LuZyZsVsE/bIeG7SSSGFqQ/krf8gEQiFfDkuqO8Z0T1mORJttEI81NnjHCXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwC9RR7a9qcKMeVxKo9seITXXEddcV+OhWndqDxqhmTjmuJUxj
	3shZBWjV9UfYJEPWlROWKuq6EsK57qLoIZyOQkJZozRiqcTRE0TLJ412RQrreFs8kzTDHUuuIIb
	ky2gWzzO1r4It7+M3+Yh+GqacgFI8uS2MmgrPvG5SqQ==
X-Gm-Gg: AZFdTZeKEDpFosEoqBLunwWPXBPy7M8OkFKoA0v6uPxEnWfuUVhKH++2N8qqx6Es557
	7UeXUg3RbZHBkvRWOPL8UQcvuYLHf7PTnI5h8pF5CdBE2Fs+AvJ2cJFMhD6lwgDB4bbXPJF81Tv
	L1xFI4Q3hLMBMjijz0txNb5HvH2Y10Z3h7QPiq02c0yKqxMOU9SSiehX2dpv8Y2k7I9m8/B21DR
	yXBPQe43A05TYIhwkBifVKTq3rVOX4uwJ+FzS9aT59dihMmTpRoUKw41nq5o1qxQmNiHu7N3QuP
	0yuJgTInQKporgsJhedIIMKIJMGEqVY6vHRQsPHb+7D3qa2TAEySOt2oTk6l6CJqyBCBbDmax5L
	6ZuVDB1CG/hHTw37aBSpa1PV1MaFKY+uJzyPRYRM9xP1vz9BzFE1y7faPrWPvyNqNFuBYLOScwY
	PzEqzKbXbbZCCSh74NAd2C5gadiEIbVT8PaN3ROYmoucOxyCgSauIYFCcVXJADpP8IgnBbHYEyK
	kcuJPFMtP75OSSVVA3H3GcuhlanElHetgMO
X-Received: by 2002:a05:690c:e3ce:b0:8ac:e48c:4f95 with SMTP id
 00721157ae682-8b76f622693mr20188337b3.1.1797174540848; Sun, 13 Dec 2026
 07:09:00 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 09:08:59 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 09:08:45 -0600
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sun, 13 Dec 2026 15:08:24 +0000
In-Reply-To: <2026-12-12-1-daily-reply-0021@kernel.org>
References: <20261212-blkrqf-612-v1-1-33b91ae6fa4f@certik.com> <2026-12-12-1-daily-reply-0021@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 13 Dec 2026 09:08:59 -0600
X-Gm-Features: Aa3M54rP_8oHr8kpPIQMmDPQ-F6PpZbR5oxYJgMFuHzGgHzBwL1WIdvZOkGn6Go
Message-ID: <CAFaZ9ersBzWaWPzFGOPYjcj_1mpQEg-3mQA-jybvxDLtQ9ujHA@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] blk-mq: set RQF_USE_SCHED when the operation is known
To: sashal@kernel.org
Cc: stable@vger.kernel.org, Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	linux-block@vger.kernel.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 12, 2026 at 08:02:05PM +0000, Sasha Levin wrote:
> Could you send a v2 that calls blk_mq_rq_time_init() at the end of
> blk_mq_rq_late_init(), after the RQF_USE_SCHED block, on both paths?

You're right, thanks for catching it. With kyber and mq-deadline at
iostats=0, v1 completed every request with start_time_ns 0, while
v6.12.121 and the fixed version stamp all of them.

v2 does exactly that:
https://lore.kernel.org/r/20261213-blkrqf2-612-v2-1-77bef79cb63d@certik.com

Thanks,
Dickson
