Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520311;
	b=AGnDLBaPY9YnVlsKR7zrWCRUltRyy4TAX5PtQTTYiqK7AXtdmTk5/XIoFQba2ssX/b9a
	 oLL8kl2gfTHHKoMSd2yQ4mHO/2zJeWgHo/5NM/dUksQYyBWitEp6wSyw/EwAn++wqEeU6
	 9u4tR886Muz00zL6GV/utx4cFE8jQQvpq5lNQaHQrIWnGo1jq40D9w3ccXwKnc2s7919e
	 EA0nDvmxiQDeDdRwRNaR7ci06/wn55S/TkVlEwKdKb8xtNCOTY2OlM+fDx5gwOmi+L4Bf
	 vGNRBt5ziHdKRXfTm7Ho1s7QCpY87gg0Q5CidiWL+bESx6j15k7LCFfqqwLEikys45A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520311;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=JASaaou71eIKxZiaUb9+G1W/c32qRv/+Z+jJA6xFkUw=;
	b=YZf6D9Qs8282aaxDfnhq62CrP9kQBE9OMT/PkiGqmP+a1UD62hPBhYNuU2yvU6+CvYTQ
	 W8XO6tGFwuBWH3sMzMhnIOmoF7b0a7eA6WVaNOBYlIfaCbPUAj1VNfAmfnXKjW56A7bKl
	 ZD6pyMPqJxHtt20ddejnEL1b5mp2UnzUEVYjnk24CaE5iF+EVBcoQuVH0qpTdHf/TKAqi
	 EWnoH5Cy2SJFTHWYX4/j3Qmbu43rhMUL7W7S6QzgxXsC8udoJuJv3E88NesZ1ZDa0vZuu
	 61frTi2NlwD1bq7eunhYue8QohjdKG0e7ufTTvIgx4qK4HELzslZCaxfdonlOSG3BOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="GB20/VZK";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OBNjoN27;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE26606A323
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 15:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE26606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=GB20/VZK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OBNjoN27
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 3E9F713000F4
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 10:11:49 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 10:11:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797520308;
	 x=1797523908; bh=JASaaou71eIKxZiaUb9+G1W/c32qRv/+Z+jJA6xFkUw=; b=
	GB20/VZK74Gtjjk+13Ab5tGfTOYOqDQRQOcYXjYJE4Xr79Mz9wxe5OS6WgD1BTKb
	UsRDEcbiRVI0y0I4D78zTNrl+ZfFIQe+3hZAVuGIn3is4tu+NcSnJgNjYqGFNnhz
	DKMh53I9Ja2VACKxcRfQJ3mtRqda+QgK92E5GNOSeTZd3x4WZBTdPoSP2k0s/4ov
	tSV7KnwflihfToo22XOuGe0u3d5sNiYmy8LR1wXi1xypFvlthsYP5Qwj70QWVeFI
	7DTCGlAi+zEWm2i1GIuHsOMzJri554FDQ38LD8AmkXI/RYM+TiyRyBQc4yJHPWYe
	Dhm67jzox4DbBC5szmV0ZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797520308; x=
	1797523908; bh=JASaaou71eIKxZiaUb9+G1W/c32qRv/+Z+jJA6xFkUw=; b=O
	BNjoN27/j4yAcVUZAHVYymH+mSHIetOjDXBiyLwGq60JghwZW2huGGVbvAu3Ydlp
	XEVKpWKCvTxyqOSvquCP6uD64hfHmiISKhnjbMZvBvfHZyrWyxvOvhYTKizWaG/x
	fLslZE/aza6uP6BqpTp0/FxcWOP+7k9kQVk0mqS34flIz+qK8k+2xIKNm6H31r53
	e1PibHmWcSGt0xG0oLrSAeY0Tzy50kn57V/xW5rrdaTyCE7ph8B3mY1vXsErnAWS
	JBGb3SDDgoxojcpFveOdPuwFJzwg3l3+fVFmUEeNiDbMpxmjIJxRu5KSAzmIgVMZ
	XfNid1nKziVPq+3SdVRqA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797520308; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:iFERE97RgfHe8G9/m0aojIXJlRspIYz2UDKHgBDXWCbDGvQ
	ccXZO2hjtCQySoHnvD+ze4sswZlIrNB+jEs7zIaZx9rZzZ+BOWSEC9lDcN0i92ZO
	F5CemSvrsuz7Ce3O4OQz9V58VUBRF2YiVuw3kTnYQIYsrfR4/dRNHBytxGO97sG4
	YpU+q4gwdjAp3aeokRzBbxZY1VlGPKWPO464klS7FWVcbujrlseSezQq0U9hK52m
	doWowS2VpA2AsCUDIEaaxtN0I9FduKRrdnex280GT6DK01QIyRMWmMr9dfFF+0wa
	FvAAutb/EkRlULqkM8POKUBVqTrgPgvR//Mtz6w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:oAuo9h+tHAlfWggLN47wxok4SQJfk3/grJmR5Jytnlw=:JASaaou71eIKxZiaUb9+G1W/c32qRv/+Z+jJA6xFkUw=;
X-ME-Sender: <xms:s_sja7oX7l1gtIS6bz6l3lrBsinkwJbHqz7qN2H87mB-BClPKe1duA>
    <xme:s_sjawcKuO4VIqEImIB0eWaZhYwJTWdFw1phflGYj08bMGArzpaTx8jIy5IdtLLW5
    r9ZW2dBkYnXzcLTcAXNWpNgGnX_0vgTYFbYPbWa1U46gBUGlau54bGI>
X-ME-Proxy-Cause: dmFkZTGbD5zQwo6xwHTTbxMQL0Lf6UejL+yOjtvy8HMtQXixQCIh+hyeDGM4fVZiwcS4eX
    MUcDipaJ/twaf5WnejIYC04Am/gxrfD9R1sv0Vn+VBJH/iR0HNxMQzSPnk5vpP7jVfljRx
    +pzEdB2JELCZT7OBJMniYk+ksFgDRTc3QCPJxPAjit1ILi5RIumisxxYmK9M/ID84TmJ4e
    J7CPU7aWwvn4wabnR67G/W7SzDKpMiYbvRhN9aZalYnon734NVNWBPrBxMq74X4eP4ycTD
    o4GFOChf/F+dBkXdwaA/Hhslv93V+ZaWBvLQ2pLUgqIvLL9KzDXDM1cdTymo3YRFfDcgRn
    MZWkHXDzYRXjENpmqSnWF2msbc8Ulp3Sf8009eLVvo5qImmXTtVX0FJTiHE3ARSZedUq9+
    aaD1Rcy1La6JVl7Iw01n9Cg6956XpUfrcIx0MJGMUjLqUGwrP2h5ER7I7fLulu6jsw3TDz
    rlclIrm4/OSSE191wDJkuoViDwt8A/VUCKj3lh48NSMOrhUfxqVPmUOfbzSRUx38DvMNDP
    9qTkEO+haQnmMY6yLJ3jauUdh/2nuaP1W+O7YfhNxACNmF1U8n83iDw+Sc7PR+FiYPX9a2
    7sEcNcdUP5/BYZU31OCk1kprjGvgCzapaFusmZnWM538OjoD0mGMDUGv+atg
X-ME-Proxy: <xmx:s_sja_-K657rtBiKBQeKb3XmHTHBPAXkazMc8zPITeo-QZBJeWH6Sg>
    <xmx:s_sja1tmKAO84Mvk2_yHtrf-_LeMDUV1IFWNgZvgsSccGYmJNLsCWQ>
    <xmx:s_sjazrlSxKkfCHp9hUYiNenyfjHXmB1dkO1sX2LzckdBwkkAVnlyg>
    <xmx:s_sja5qzcnguc1fG5GQBlQbLZysgQYPr3pjQTdiBPaEob0hTFIz4Ug>
    <xmx:tPsjayQdZO5DczNhTZXNcsKWaMp8iJ-buRTENgfisR8pQeckmcclK1Vb>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id C2458B6006E; Thu, 17 Dec 2026 10:11:47 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AgRk5jLVp6PN
Date: Thu, 17 Dec 2026 10:11:27 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Lucas Jacques" <contact@lucasjacques.com>
Cc: axboe@kernel.dk, tj@kernel.org, cgroups@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Message-Id: <1797513520.e73e880499b31a6c@bacik.io>
In-Reply-To: <20261217121929.33229-1-contact@lucasjacques.com>
References: <20261217121929.33229-1-contact@lucasjacques.com>
Subject: Re: [PATCH] blk-throttle: read jiffies once in throtl_trim_slice()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 17, 2026 at 01:19:29PM +0100, Lucas Jacques wrote:
> Read jiffies once and use it for both computations.

Reviewed-by: Josef Bacik <josef@bacik.io>

Thanks,

Josef
