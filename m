Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796455505;
	b=C+V1wozynGqq42URkVEQi5lvvzgxeVM99R4d7BBGC74tYH9F3Bl7dzYhaeHOF9BCmEmj
	 GGENRRNp+wkzLYW0tH7lRdrR/sDTqxNkwrvwkSOdlZMtejJpQJih7x7JJLBnKtJGA5WWT
	 JCfqoftO1xjzTDwa2brO5KzA6t4dxspG43nAskuE+c0KVQEgL8n1fQNWWzSEkz/zCPlqt
	 m4of9ppq/+snKl20cetkcwW3KZxx+EILvwWUbnt+MR0zn7ht8hLcC8eTQAEALMDrgOf+S
	 snxWk3K8FIEqKPR1qh4P/ly5AxFJ7qO0VSgb2ylk3FoLD92Ef+w1KBqa7YGS+Q47Ibg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=TGe60EYLo2pZ1Luou971viK5EVyVqXIPhrJ93HW0hGo=;
	b=sISwzB7GPqMqtjvlb1nswhSUZ2MYOwshLHHjr6+EMKspHWeJE7x6Pd3Nh4eQRaSWLDd8
	 ANkWaTX2rBOuLYkk8GywNMoRGul/ptZhnRzeNEIyS97xNQ4dSueXdIOpn2Rz+wAJJdWuQ
	 RU9k1BZEsBwrEbPqyGI9p98cHNJr61bSKF/qCoR3BC0H+S9hW+DnFIPdvcGYAP2rwTtKq
	 Wqmk9cl7AqYxbxYVKbJAEtzOE8k7pPmR/pIfT6aM5sqHpdPLlZaKfWGDZE7XrCPx1PM8P
	 vzZc5oTXFk9NJHVQEgd1FKUnFuz7Czl1sexCClR96EsBqB5VemHpgaN/z6Z9//Ow9DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4rVtw0F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BDE606A322
	for <linux-block@vger.kernel.org>; Sat,  5 Dec 2026 07:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56BDE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4rVtw0F
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71ad047710aso930802eaf.3
        for <linux-block@vger.kernel.org>; Fri, 04 Dec 2026 23:25:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796455504; cv=none;
        d=google.com; s=arc-20260327;
        b=EPGp58oV//AsYsGaGXHvMFq6ZmdVjeGjKrLPAOKkByQEjUTOxKd7e0HlwhxivQXaoR
         WOiKAtHnKpvTmbP4BHIadp7KWdfwTQHcdtU4/x21wWG/qRfIOmxyz0FoqcAt8nH3biAP
         wXQiO6tuk2XnxzGKaII5/A6raumAuVO1kQiBur7KaaohfPjO421GZcrXM1rXGzyXy969
         6BWT6wRsrIIrFv1zYXhH45OwqEN8bWm3131KzUZUcROPSikmNaJzFw321NxvGDxMJM0h
         nvNUUrm8E0m3NlLs7+KklkWvws2ns8QMyb9yCHbsx5J3GzyhBXBsb2zfGzoVOn1LOa4j
         bTnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TGe60EYLo2pZ1Luou971viK5EVyVqXIPhrJ93HW0hGo=;
        fh=msCQr2n6MqXHcw6pSDvurZcVxrP1u5ht3wJIFVgaB3I=;
        b=Xz1kJ/WCPMMNoaDMEq+2jWn7i6UqvQJuRJz4hma9Q77Ec6hYvNzw2je3Z1LwI/JQIn
         d4zMpaC43cOhHdJD6OGAgnTdDKupewrY+rBSo6M3+BP37aMGsPekaoYmnLtN4Bnlo7Pu
         jpaZbZKeLb9T8tkrakXz8j36Evca3TujhDA6s/UFGyyXiz74jxpADEOhA6Cjjd3YkmVY
         qf9SP5bRDgheFXnrIbiriyKd+X6P4UlHEScs5hpe208IxgFcBWWycFh5QwbETihPMjEn
         wtrw5JvWt9NBbj7L+DjRD2gXuARYFFHDLw56pUbZyqq63JkSSw0WLVIud0n3wK/lHcqD
         nfPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455504; x=1797060304; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TGe60EYLo2pZ1Luou971viK5EVyVqXIPhrJ93HW0hGo=;
        b=z4rVtw0F8CIZN1iD+5oAoHphxOmGyKhuIMa2AEdFtnmmfiB3paxWB8dvmaznX/r/2l
         6lt85zGnwPaBaJjP3A3CmnGeUP3gcYNnHDDm7IuEFEnzoYMMqbysHPV9Cgmi/j/zxUtq
         CpRkzyI3FOhHJYPi4IazNZiH1Zw/AxINOF58xCZZND26dGLrThEruAR0clp4+Jgr0omW
         qBYfzUPrid8eqkp/KA/Bc9uQzouDVJpkBjP3fYOJmErl5+nwMxGmoUupoDgCY5EdJd8w
         jNy0VxL4ACdE5iCgXZG15D88VBNTJ40yR42qdFjgoo4QcggqkUy/ZCotEMcBHpjsUjsu
         g3Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455504; x=1797060304;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TGe60EYLo2pZ1Luou971viK5EVyVqXIPhrJ93HW0hGo=;
        b=Hh34QRsBpBlqbTpU7Re3jT4c7fJ62t4/Ek4ISCFQ7ecriNbYjwwZSZZU8GKzu59p3J
         lICWk109IYgfIFpfMNZIpWvKUAmWgJwq3OXrUwVhkD8/n2Mq3QyULF4h1DFN971QYltc
         +RyDtVm+9jFKfnpuc8agf8Ce5pnkMNNGI2FKuAj8+p5vQXjo3L8AN+x5YG59EXaTVeBb
         87FAeIi928FizeJn8jRSwCEz7c2K+/JZm/tCNMOxAz0TWK28c4FZth/zQcIKVN2PIoT9
         uwHyx6zg5FRuuws2lq+W8FGaPre0N1+ftuqkofHMUB7M8u3eXAsRCa023wigRiyOg79E
         2Qmw==
X-Gm-Message-State: APuU4Z/iTpg+H4k85jFccuIru7hm43+Lbc8ec/UDJM+IGcmiP8X9iVWk
	Ks5DGcFdTny1M133NiS+gsJYtJhp3Y8VqG5tXrbVwmicdF1zDb0pxjUPzNpGwDRwuh2UJyV9jeX
	YSGNiULfHUOpa6ak2Q92cmE1QLQ0pw9hucA==
X-Gm-Gg: AZFdTZfUPh4VlwAtSt15kdy1AHWuQocTikphw6pyljmfzdSJuQmwtYUVJlCNuOxBVUv
	48SsBUR7qMu6hPSbzrQo6L/aKptZJdpqsatJyriwizYwqnky4ySw5ZdmddkhA2KoHHTaqY1Ct8y
	ZSoErBDKo/lAmZBo50CCLE0lrPzhLUzmSvV/3q6yOVz7buQem40RwigOEO9DrOQs3q+sOnlStnB
	XjEihfBVSwf/EiDZl9s7FcU72f1SHs0GE3dxs0jsWg+smurw9pZ0ZMgL3qdrsjkLRIczZUiVd/m
	OirPcr0inzmTRmNcCwkNw8XuLZogm3jvDIlQbAfIn52X+4dAVEeC+DTojSiwmFqH34P4n0vhLqq
	nGWJn6U6UAPix8A6mYnNZk3Zj0iZGUmdMGCg0GKl+EUOk436095SBllsiIfnlwPjTpdJExCg0Mm
	gCwb+cH+QRci/Hd0QXe5LqPSmzCWLtsv5PM7BFst3byyo7RDf6p9cDKzw8+9It4Ha3RPM5BGCX6
	g5TmCcYQrZcN5geNfEJBoP42I0nrM2cFO4bbWdZyow/X+qpNucK6XV/EeZhaZwKYpFf2g==
X-Received: by 2002:a05:6820:f023:b0:716:d376:1676 with SMTP id
 006d021491bc7-71bf22e236bmr4037062eaf.87.1796455504327; Fri, 04 Dec 2026
 23:25:04 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Akash Kumar <meakash7902@gmail.com>
Date: Sat, 5 Dec 2026 12:54:53 +0530
X-Gm-Features: Aa3M54rGPxPrnjfTCvcjS-9Yl6nStNFIXJuVMXOs_bg9-FhOe7UQLjSfC30v8JQ
Message-ID: <CAH7bVTsgAjmO9A+Y4k2hA54_0m5SD_NVB3G0+OW24YNOwWHoxg@mail.gmail.com>
Subject: [LSF/MM/BPF TOPIC] Known-failure lists: record x of N and configuration
To: lsf-pc@lists.linux-foundation.org
Cc: linux-block@vger.kernel.org, linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Known-failure lists in fstests and kdevops hold test names. Some entries
add a comment such as F:1/N. I propose a short topic on whether the
lists should record x of N runs, the configuration and the date, so a
reader can tell a deterministic failure from an intermittent one. LSF/MM
2022 discussed a planned rerun mode, exclude lists that depend on
kernel, configuration and device, and agreeing on configuration names,
and kdevops already writes per-configuration lists. I add a record
format and counts from the lists.

I counted 13,333 entries in 773 kdevops expunge files (main, 5 December
2026). The files are not independent: only 360 are unique by content,
and 6 of 80 kernel folders have any ratio. In this preliminary first
pass, 924 entries (6.9%) carry a ratio, all with numerator 1, and there
are 25 distinct denominators. The 101 groups with a ratio in 3 or more
configurations span those 6 kernels. A second script counted 776 files
and 13,442 entries.

These counts cannot show a configuration effect. No kdevops document I
looked at defines N, and I have not read the commit history, so a
denominator may mean runs done or the run on which the first failure
appeared, and the two readings give different expected spreads.

1. Would it help if the lists stated whether N counts runs done or the
   run of the first failure?
2. Should an intermittent entry record x of N, the configuration and the
   date?

I would lead a 10 to 15 minute short topic with one chart of the
denominators, or a hacking session. It concerns the Filesystems & VFS
track.
