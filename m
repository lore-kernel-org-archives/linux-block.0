Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243378;
	b=zqwzpVQgKOQHn5Qb8TwMXIFhmEZBi7qG8qjaZXsSMUy+C9zQJGyhMTLWZQqpjMLL9C8g
	 DRdxsBfsRLdqgn34njr+p4TbYkx/El18zP5xulRok1Rs9qYalBCZzVf1Ab9bWYudLqP/D
	 KtnjBBS4EGJlMxzzAtfXMIsGnjg5yC73G5qEY4WPHKAB3j6igicPoIy0z6cWIPOkLbeja
	 5FnJyDh4K8cQi/AKoqQ1rUZUj9U0ZxmlhiyOXBNQWeRQmW89njECJDht6C/Gem26LFnIu
	 zxf1sSYXmEVzECZUPBA/5EgI74k6/aifnDTktE3YpKH0fRlvWMUTXRTmyBJ9+sosung==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
	b=PZHjIPyo/Hgo8MReiO3KgEYh2uZK9QWYy/4XvqlJS2iUH80bAeD5Kzumw3hoIDclREHS
	 k/eOsRONU7no+sRxWpzfrEZubPOsosu3Z2wNt/lt6KC1nkqWBI/+oFgOvOOTmkJf9fgr3
	 5h6aaaSCBWvO1vR//utMjFGK7B4T9gCW9PpfUe0D+lyfd/h+5Wcb+SMgG6fdkFcfEnItX
	 WPgqOKwKmV6B/2yOIiDuIjx5Y7Sx0GKWCvBgzaF8PV/RJ3EToaGFzmzvmFaiEtQb/CB7q
	 4I/zb3LW0uGEuBX3QJOFigwpDDKI0kQBD24SbeW5vyMSeII82PLgNrX06kw+v6TjTFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSP1gYGa;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2673D606A32C
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 20:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2673D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSP1gYGa
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so13751953a12.0
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 12:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243377; x=1796848177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
        b=lSP1gYGaamAaj+u9CzBhVK6xenNc4MkHAWxzzIqPOgafaoyzrOGRILEVM+pNKC83Pc
         Yv24rETpNfCj2+DAK2MD2OcIJVb1QmSt3eqTfcrfyQw3BDqVSs09mJ2yfEZ48nL1+uWg
         9faUpl25Fwk1uKPTpxe0fUdysg5AO1x5c+Cf+e6yrHWjG5o853zOVGOvfkY8E6ImQIyP
         XDwtx5o4cz7QCSVoq8pWQCXHrfW0esA4fUSs76pRBDTUcJgS+kRY4wwWVSp/cX2Xl/ab
         9341HAecvsbdX/7oY/JiIfmbvKX4XUqo9end/BT6i/1oMxyH98WvG5XjvmCCLzSm2fcW
         u3qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243377; x=1796848177;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
        b=GOpZvzVPcWRwCc63N66FFsaEj1ipsqrjv9i+8sE9E34vmdlKG2DpqkjDFUPdbS2FMh
         jOf2nhgeTreGPbuYNKFRU+S87AcyHE7AzQZoAnWGyX3Ib5GBK29CcIx+CifJmK4r2nn/
         3sDsJcYQ8ojSa7bhui3mfImPks5GnfALSg4lPxZBFCmQ1CJEWgxg4aGEld3e+HjoZdPU
         s7YwwCgnBKfU6j660XC8EZ9ThS/KyfShkdbBcAbngfzcZCTjzco6OerUF2u20Ag604Pj
         /NygiC1+8l3KVL58f/8OAVHT/YRw64aLTO6EjndsjZNQTioGQIiy0jPKPH1OzbfGp/Fb
         9yGQ==
X-Forwarded-Encrypted: i=1; AL+hErGZy1JmfeqtgkU+zcHhE8WJcCeZAlI/NqsQH0VKVrfs2EVSuNHTncPRl6Uk7rdk0+PLs4JK1/JvVj1o8g==@vger.kernel.org
X-Gm-Message-State: APuU4Z94qH05TlD1UcVW0h/NVh3XYC9cEm1SFVFiroADzz9UiZC4VjSC
	VHtWAq09pBUjDuhp2b3MSqdALk96KygLSdJgye54R9mKZl0WxWU8OMR7
X-Gm-Gg: AZFdTZd7nJugCsN/mbxwAloe/EB6tN3CsIU6atGq/Nz2K6+zQKzMy0lT8ntNufLvjwW
	gPPhV2uq10OwhoBdC33cSbOV+49trQhHkujHEw7tTeqlOtvJu/SuRX77zQ/PXqsSyf3NGafskiY
	hEe2Iq0Sv69431qwzIK8NEiXfGNLqgj1uwbzHNJ8gLFfwkKhx5WFuG5ppo+CgwIVDFiqWNTblZ5
	AaGfP8Ajv0811v8wk+0zHbdQt2mK0z2AT6QgD7kTKlpkQg5pFTR+gTBdAi2ekq+iImGsaHZTqdj
	U2Y/z+BLClQ+DBHDeD6Hw8jPaU5diN9WLhnCtxU+VjRanqeYGkBt3SURJUDTf1YiDYPaZG+q6iW
	PrYcqqHbaGHf8IhG7B47hqQEEDuWRzKs/GNTgS1I4PxpeKkvauyz8swhEcplVBBwJZ/Um9kwdaG
	IPuqIrDloDZYnX38CUaJTFIctccBDgxvETNu21Hv9I6Hd52k3Z5YgkuY5VvHRr8wnHfm+xCGGDY
	2s8cmpyy96cXcv1El81JcY/Ug6xm+6a69WfViSCmAYCTbLONeSoh8Cm+zt+aXM+wu1IZ+8bXIqP
	rkNSiE2Eqmosecny9rXSJ2SZZluc9WxNmvYA5gcwWAx4mfc=
X-Received: by 2002:aa7:da51:0:b0:6af:a64f:bd44 with SMTP id 4fb4d7f45d1cf-6ba37ee193dmr23011065a12.45.1796243376569;
        Wed, 02 Dec 2026 12:29:36 -0800 (PST)
Received: from localhost.localdomain (luna.k.pl. [193.239.59.185])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm17092163a12.5.2026.12.02.12.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:29:36 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: dlemoal@kernel.org
Cc: dm-devel@lists.linux.dev,
	agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com,
	shinichiro.kawasaki@wdc.com,
	hare@suse.de,
	hare@kernel.org,
	song@kernel.org,
	yukuai@fygo.io,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	john.garry@linux.dev,
	abd.masalkhi@gmail.com,
	linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/1] dm-table: dm-zoned refuses md RAID1/RAID0 as its regular device
Date: Wed,  2 Dec 2026 21:29:34 +0100
Message-ID: <20261202202934.665284-1-illofspeed@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <27d958f1-4ecf-4d54-9dbc-51fd11840625@kernel.org>
References: <20261201121037.366367-1-illofspeed@gmail.com> <27d958f1-4ecf-4d54-9dbc-51fd11840625@kernel.org>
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

On 12/2/26 07:49, Damien Le Moal wrote:
> Strictly speaking, the zone size is *also* an I/O boundary. BIOs are always
> split to not go over a zone boundary.

Thanks, you're right. I reworded it in v2 (sent in this thread): the
point is that the gcd() of a zone size and a regular device's I/O
boundary need not be a zone size.

Thanks,
Kyrylo
