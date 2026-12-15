Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341914;
	b=yrwlGFTO55Yl1tfFbLoNNSo3BNADkEHhkXpAR1iQzdQXVO3R/QlOslAuNYUDxdRv/EMZ
	 bAJg5gfSeKstGp2v+tIshs29GwigHTdFXdW4OZyGSQPf2kLM/dEivoNmj5043avqvc0LK
	 RC5hArZR7rl3xcHtMaRtAMDzdmGonKKvnz3lyKwFS7BCCpbsdLyZhkYF0wFQJ436EXa6l
	 YnMNfyKoDyzMgsuMA6Q0mxHG8jxCW5dbnho3/nPHQKtCIKHZE8irGb0EEkWuWIk7OiK4d
	 dH/x/jztL8pXfbHLCwBAWiUWgT+UE2cDEi3RrTt8BuA0cOz2CGiYsiok4rlz77qnAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341914;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
	b=aUXdwKrCQPthwQUGwbcr/fQ6KRmpyXTwNIGzrXsZrSrlo0II8aCrXKWiLSu7OqJReXL1
	 K+Tp8ygSNG2lep1H3AVbbFRi4ioryE00agwvooPzM4tFvoANwPkIGiwucEnB9l2D7/o3y
	 TtiIld+Te9E6Zt3uLcdpeE8T695xDm3Xaj2CRK9CmzPO5QL1EzJJIS34tt4M0aVJ+UjKv
	 h7LAXXJADWqEGdgwE/JRBQrn17IRwqSIlFJHx/I7q+ywGE7Hfsde/a+Ow2fXfQm2lUVsX
	 rkbWorKYuLkDH5XHHWfEd7M1aO1dr3TbqCHuzYVpwIgJGKtW4iKF5WJvzG+H+LYNkjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aOSUHYrX;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Q30AFxa8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1D1606A329
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 13:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aOSUHYrX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Q30AFxa8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797341912;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
	b=aOSUHYrXY/DICgD5qg7WEFcLAPrTe+bfa5j/1VkhqabtFuFzLBP341KXjAE/wgf5Dxsmv9
	ohw/L6QtQiOVIhKXxdjp/yjqdQvXIXVPu95L3OILSRZBiyz/0QbSwAfR7VqizWsUoHHU/W
	ldUkV5TltPHutG5s5tVhnE4mfEOcxYA=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-63-105qAp5gNjSdwrkQQYLCVg-1; Tue, 15 Dec 2026 13:38:29 +0000
X-MC-Unique: 105qAp5gNjSdwrkQQYLCVg-1
X-Mimecast-MFC-AGG-ID: 105qAp5gNjSdwrkQQYLCVg_1797341909
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5383d650f2dso12089151cf.0
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 05:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797341909; x=1797946709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
        b=Q30AFxa8TFWkEFq+VAMP2qkb+86g7rQH9ije6TMBHiHbkA2LTPZxTpPwxwzM2vFy93
         oXr00cp95lEXEvj0T+IBNwjcXY+deCdf2mzTtDrwrl9gPIvdgfM79KOCkj8Q2UG/VHfY
         QxAOYwKu4+4eLlwFm8U3F3udCGu6FaeE89QdFgCel+qUOr4ZD3o1fh87uRWmuXEynecy
         te3sbKruL0j5mwNxe5P3hpNoh6cvyIxxXU9X48LdrDalUQMlMhMjXEUer49qBrVEvruQ
         HKAW8/ptP/43CFDWRvtooVCUUaffSHtBJuXyQKsQhIDRfxlLEDk1KlmRmFS+HtY5oQEp
         6Cdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341909; x=1797946709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HAkSY02S4oxXRffTqbyZJluRa8AzTWYAYjGxGCNzn64=;
        b=qOaOzoBZj39r/kTl2XXXzCL8SOV8/9YmuVFWtQiEshaaIWQYfKmepav/GOGtdFfNTr
         JHQl7rB8bUMnEOQhdKEEdOfZSSrgo8oH/Tm9avvXVY/wMrpjcN1667RwJxmxZg3O2Tze
         O4TZp+jSxzPO6sNuCypYgv9kRu6WJzcvDgvtVlru16vMMBpUhdv3t/MIN1iBcjO/nhtL
         MGj0ezN5Mje60kAZd1xueBvigxg3q68VGzrg6k6p79g+5EmmtSW7cckAB9HuPx0+BUG7
         yoEghVmiZUxsOfMU4ItioJUsP4NsT52ly9tRB//NlEpI/T6D3D06Awkc04JBh5TTlCcf
         4ajA==
X-Forwarded-Encrypted: i=1; AL+hErF2h2pFsKBa++AS/10uXfwio0N8ePsN4HUGpU2XxseXqGTrxEVNIFYMmz2RXE3l1+7C9PmIgloG7dXl5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkBsGRg0h/rM5IkqmfZrMdRnA1g5Y5+yDNaAvX+xwqNWT42h5p
	8POqRVghqXhSqeN25Kv5rQ5LWjrFx/Zqvs9Ep32i2CqmAz36GUz30I6Qfrw9raB1vAJGOOIbp+e
	ZvdsBL2hDabbGV3LB5QAs4fSCTXLVSCQU5zbPkeYJsWqjyowhwoRN+Iuq2DotS8y+
X-Gm-Gg: AZFdTZcmuZuc5t+rGCqYPBNP+YRBcOSgXtOckw2iuX91Fkx+6ZVTvWVHMoXw/bqwaYb
	bZriKL/2DBtNI5rkAzGe8NAbUl9ZVGMRLIKRS9owIenP1DYCwtTjBczHudtbkGApBf3uYct/Qoq
	z9Cq8M1gFJn+YGHUOPxNLv3fFx+DXE1IhdrJ+wcJfhOkqerZPdibYFdUe4pTmh50WtZD4ea9jaC
	FD+5NgNzuc0OBWp8jFZoRo3AzbNPXog/8WQZ+3hjPG/NyXLDj7Vzbv+WAxy5TghHhos+GRwmRp/
	VA0F5SnzdubOepXHmLmujzxAhsMyxDMrbNfrc5dT0S+g4bqdNXN1yvoWF5K1PBy7cwIq+kKz8Nk
	HyuQ5YSr+vJvlptfDgWvjnWVMvcUhqSaoflBMF3Csk259g4nnpu2r3HARg21HvrpxXTdJGsS+La
	X/VvfFke++FSyEw90ywAtWwKMJellCfcs+61KLrOPJ1lUg4MkZAtuqa8G8rYgR6BWTFRFPJ7iQY
	HyJjAkTKQvlv5gVQTCogse1VBumgrpO4odVGE07OBk8zf8h4n6X
X-Received: by 2002:ac8:5a4c:0:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55eab59c507mr144377491cf.43.1797341908874;
        Tue, 15 Dec 2026 05:38:28 -0800 (PST)
X-Received: by 2002:ac8:5a4c:0:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55eab59c507mr144377091cf.43.1797341908355;
        Tue, 15 Dec 2026 05:38:28 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56032f6bf1fsm12027201cf.0.2026.12.15.05.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:38:28 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Zijie Zhao <zzjas98@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Jason Dillaman <dillaman@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rbd: validate striping parameters read from the image header
Date: Tue, 15 Dec 2026 13:38:25 +0000
Message-Id: <20261215133825.3656398-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-kbug-l2494-v1-1-50785e0361ce@gmail.com>
References: <20261210-kbug-l2494-v1-1-50785e0361ce@gmail.com>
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

Hi Zijie,

Checking the stripe unit and count before narrowing them to u32 makes
sense. This also preserves the default layout when either value is zero.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex
