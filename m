Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608604;
	b=wTcA/OzBlu49rZJEMCbf5FDj9DJ8TjimX60Suo9BNnlqf1tgLdGk93DDrGJPJnxlSwGO
	 riQ6BEmGvVZZBlpkOKtAMowbp642ud+90jvrZXJ5UgD2wBWWWKc75gHz2PHeeYo6wc5P3
	 PH2Tzu7wn28u+HyFDtrjEwj/DJnhWVjF3lkL1oXzobBReX1iNTvhypSvSeL/Yy2C+zCV/
	 sQ3Jv1em/Wg3EFrtp9PlQULjla5/IFaPMTq60Re9zeKjcuSmULizTZjs32wEMrIacUiYU
	 u4wPn3pIp8VPzyfjNeXdvG9oj/uyjEQ031XmtNNz9mtFA7LxTZWww3h6Rnwv7yCabDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
	b=qQprn8lfvvgxYimEqbbuY7tE/RphfnH9OpwiXZfBuqpCuoEcuWxc4KYgEUPXTywQbjiY
	 CnrZJErgYNCoIKE5Fin0RIjeZVEHidfK1QZOqPkdJizgCqqHm/YAQMTCVpqdItqbm8fBB
	 2ZRnA6H6AiH7vgDd5gis3yUbg931zavr7UYTONDI5rqtQCw7XOuPYNNL85IVhireNg8Dk
	 nTC5oQ6LOS1R5J+OmMzHi8rknTpdTOVJVfVpfxBaaJL4beQhtKuZMNMR98UtbZFM6KivR
	 2FE8hsfbiZ2N8WkoCRfdTKUvvBinWxX588+r/RX7rgZEl0UREBQkTRqNRfWE9N3J/3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BCNmTf4O;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DAA606A331
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91DAA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BCNmTf4O
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-5848dfa44b7so172516b6e.2
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608603; x=1798213403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
        b=BCNmTf4OraIgcb73DmI7w5fhaMnQhHN9uvhfZHpkQRyoMKABC0LSE9kT/e7i0utyD9
         gyn+jXJ24Le8+NcCupUw1qBlVK8nhcugClGCb2mFLVv41H5Ldr3Ax755Gz8+VXrGChlz
         DyJcZ7b9SKN05psJ69BuQP1Hhw4UUBI5v5gxNgSZJTn85HqOA/LAzLmhhjb37NL+91AE
         8Js/Fkw3DwG50023TxwwFc4e58l9Z2JH1BkyZRKin3Tw07CRmxpJ0p9+g4gUpiiyP3K6
         d4E64VRa3tFVAeKa82fsL8E2xcUqWsR3Oc4njXzUR4NXygVx66tFJ6strTNtB9hBRe40
         WOxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608603; x=1798213403;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmwqMXE7IifR2pl5fOCpBNRUhuMv5UEEy91DgJ+xUSA=;
        b=jcAYHxYihuFtyOduiV40C6hl9HgyvV9qxHT0PctZK2edfppbacmFEl0WdHENh3k0wn
         VfzYC4bJawvX8JELmKOfUhzufkgDWOd5gKMaf5IMsSZqR0//gGNQGDJVkR0VS0V/GVta
         +8tzIdk2qElL1b/+Pqlnmg/b230rkwRzzfIrzcY52Gw1VtwdkS+VF1+OpU+0r6umMc6T
         Sn1sbUPteB/lQp23i7OCaybcAnbzDa5PdIMTu7Ll/U4ZZQ2sU2QEY4zWoolK2TtpH54T
         YEZ0J7+qsjLExAQRC3EsFQwkRcW20BVqdAXb7yGnP8SfaeOu1YJ9bW+qUv+7k16M61U9
         FRow==
X-Gm-Message-State: AB4q+uG1UQMriv/ObUZUtswskwNRuEcolt/fy5dBMP0n/IapB/IPqlOE
	no35LvahTbuIe3XBD4/dXKHqOba7+UbJR0WNyAm9tAJuOpkfQdkn1CgjOtkyihe2YKU=
X-Gm-Gg: AZFdTZeXoq41q0NrzRVqPbwLwiKn2WrGKThV/BFkn92bqyowQtxRZDD6GiLvbplLahL
	vrryBmsK7SSpZGMg3vm+CwZ0o8WhCpqv3zuq2gN1lqB1vQ27HEOuPgoZPkM1un8osRK54lbBo2q
	7Y/B6bkncr/awrRKyaq6HLU/jnGfu0IGCIz11ZSG5FeKPfLL1cl8GW60mFP7EaQPOONcCfiHN1c
	ikvAz8tIjs2Pz3lEDVxncurZ03BRPWdkwA9JgkKZRJ8kxj7al1RRCEIsNJOBnOudMUZggTaZ/tk
	itw7cpn17zasYGzLF4dKIj9tnnxUaoG+rv0KbtsFGfRziGhOOvUHRoM515sf1NSXaPcZjw/s55Q
	ac4bey0oe/92A37001/bBHnOu92IXAcGEdL+G9PP5RfmIb/83RCKIIYar+neQjfFeiXbUrA4alN
	Oak/Ku4/MtXlJI0hPtg9Fuq3lWm09advnfuO5RuzMQHU6J0qkLS89yRUvETAuAL7wXxZkmVQXv4
	onds5so/zSN1+CCtgthgeGz5trwHRY37f98b29L2s127zIvHghpo+rb9hqzbNy4Uzi55yH46Kql
	oLEFKZBXll+zDW8WXi62FLUGPnFJIwRXwGJ4xvATneaTR8WzBcBu1tS+TpDOl1RKDAKo8LqYbpO
	ws3WLmwpii1HPfztd6pu7LcrzXB5jroJK9vDA+t0c2+heuNmp3S2x7+SFztI0dhvIYgmR
X-Received: by 2002:a05:6808:3082:b0:4c4:c7cc:f8ee with SMTP id 5614622812f47-5827266c0e5mr3780226b6e.13.1797608603532;
        Fri, 18 Dec 2026 07:43:23 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d496c0sm8732886b6e.7.2026.12.18.07.43.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:43:22 -0800 (PST)
Message-ID: <bb4e86fb-4c78-4087-a6a7-915e0c44f1cc@kernel.dk>
Date: Fri, 18 Dec 2026 08:43:20 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
To: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>,
 Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>,
 Ng Tian Xun <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?=
 <contact@tobast.fr>, Ilya Dryomov <idryomov@gmail.com>,
 ceph-devel@vger.kernel.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261218150519.74965-1-frederic.nass@clyso.com>
 <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
 <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFgQXt-ANmQ+1iToE_xsmVGx_mTHqX+c8-hSFfFUA2VX5M+NBQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 8:35 AM, Fr?d?ric Nass wrote:
> On Fri, Dec 18, 2026 at 07:20:58AM -0800, Bart Van Assche wrote:
>> According to Documentation/process/handling-regressions.rst, Closes:
>> is preferred over Link: for a regression report that the patch resolves
>> completely (though regzbot currently treats both equivalently).
> 
> You are right, that one should have been a second Closes:. Thanks for
> the review.
> 
> Jens, if you take this version, could you change that Link: to Closes:
> when applying? Otherwise I will fix it in a v3, with Bart's tag added.

Done, and I also axed whatever LLM blurb you had at the end, please stop
adding that, it's useless noise.

-- 
Jens Axboe
