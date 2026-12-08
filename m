Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738812;
	b=iF/mzt13OPSrMosTAYeEsMKu8qb9kzc6FUIlc1J8vfIKkSSh3X4uHZ8A9D+C7CHPb89i
	 iR8+jgXYtY7yjDQQVFsvEd2TKmhzSLGvLq9IwiEMIWIP+S8icPz0Cgi2mLuMm8MC5G+tM
	 UXlVp4bj/vWNSY0mD6wKoiMz/kzGJLtv3kytHxKDyAfNNcyjSSY19PW9qgRfrtLSVTs1S
	 FkLk79ogNwnWAVrP0/ETf/0D9FS48BmFyQjHwNV6sbhI9O+4vgArQigYC4KsXaEMM5r/+
	 UbLyYgCoQD5RNVhKVthxmgT5gHcDZWOaMebbr8w+5dvyQWUNEdrFAXV9x5jG4NdLo8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
	b=mjo21YpZRlsI9jBw/P6GBDLAk02aXy13+rArSHRqpKskWt27UploblaPDvH+sJv1wnZo
	 PcqwMtGKN1SKN1eSOZ+Yy+U1xRQ7N+dNSs7UkFXx3g4OifYk7weZx+mPP/kISZJXSyF5D
	 LFpKRFxNJF0lmMbz+eUdPP0T6B3ptzWK+grvb4Dv1pUaoQIjj5NPI3MOkfMwEFjqa8mCE
	 2Z9PKj5jOfYePrpSApCza5lFwQVQJt8s3GzNFNaUI2oZXIuBBuwguZdyA8dX4vAejfMoj
	 sBm/8mZrHTY7gEysWJXk9MD0NinDWTiboh1psg2Zidg+AnMUGhKmKd6/pTJjNj3MEoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yPi4ottM;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2F7606A685
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 14:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2F7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yPi4ottM
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38692f62b22so9372983eec.0
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 06:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796738810; x=1797343610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=yPi4ottMDisGlJtBh9dFP4qEDU/5bbMJXgDLXOTx3QA6/mb2q0A0uPzE/eNEC06m6t
         TYrWHexa6A0BwG5SUE7DbgaqG3s0M+/XPjX7cuFYlieLT5Azmu/VIT4iup+S8crocFxp
         tZt2CumVAirbnr2aPD4GtTIivdhqY4X2adnxZpzkyUP/s+HMm7kmJcROEJ1zf1Q0ltmZ
         b9EFvOuQn98ghYEBqvMhZfA8hKan5ot2JQ1YcQ+0NsuTMllu6MPKsD7hkupj7PHlvtS8
         o8P0mMplqdpIBN7XXuWqT4OZrfha+PcL/JKoZJHEsi7da6uXlBQu0PTREqhb8r0Mgsc+
         h+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738810; x=1797343610;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=06VUywqf9fFIAGcRxhb/tVlsY9n/mG33iKeTutPA1HLDOgWd4PsNUoaqUrgFiZSNcR
         SnAMh/vgk2nlTfVqnRYzAd8bfGoVvIXM1vDOgjhLhDHsws4Q2yp/2wWp9IT/UJuG6GSY
         cwVU3E70C7PBfI++QoDN428zD3JC88lBjKv0YqIfpEGtW291sT2eosuve/BBI5p95k5q
         ikF76G8t8ANcDwG6A7jVVlifrfsGufParLQFhPevnLbEu3clJQe7+OLnYZU2ym9cmDUP
         oQ6q6Ta/eAkuBwP3tTKvAyJ/AZN+cW+R8716OddSIKDRL5Etdbwql6S2Stsjcyw3wSrZ
         FWoQ==
X-Forwarded-Encrypted: i=1; AL+hErEx1pkOjixLSJKUG6q1nG+KasyOSQEthjJyzESdtMGWzCxzMbgJeFe2EPMR22f7sqvUx4IJyGT+WwbInA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIsirDC20NurDH9xK4L16MSIXz+4EpPtobpXibs7RY5TrtTSNK
	KyXombgG9o/QTvFoCAnWpUuuD03JBajymCJs8FuBYS+51y66+2B3arqDKUu7tj8R33A=
X-Gm-Gg: AZFdTZfziaYZqIyux8n/TT5xvxJp9at2j4g4kkHgAS26hkG7Lb5rv6zT/dGZYkBU20q
	0IcX5kXglfM6aHDa8vDeyehWzjWXdp7+v5McbT4puxcKlfAa6lt62aAJs+YvxuQMqfAJV0mvR7A
	vhgL4mZ//itUsoUWRMkOdpg3teZV8IOJBxm1YLXmtVvNnd6N14gHVkHDmQ1cJ2SPu+CJi/x/yZ/
	yM3msAOeVgSzotGWVWJfthqz97UuREfusMzQzZOSfzMZ3burNU37LFnJoGoPnYWhHzyPmzWYxxv
	Ru7w7in4Ln2iFQ+iKLspQjrvxQpx3VpMJSkkjPtPeCdi5YxeiOdkZr6OHiG2gKmzz3Cc4KMUlBi
	NN0bO4kPe1X4OTDOlVaz1PV3i5rAPRiy4VkvTTRXAst8v4cl742UFjIatYCeU+McdqsjdV9ZIb9
	3Y0ugMTHpn4Arzc8iAT2+CUvM1MGAoG+8F3zioARlEMlUBdt7s6uM+25QDFRosmtxRBhMbPrHCO
	9bK+fB7hBIqW45WvGnltUtu8vy7BGMWsrRQxcl1OiQWchIZUb/i/+jlill5yzknsVaqwUeT/fs3
	9DNHmr1Zvpmzc/ZbHvtp+TClsHPd0KWTmFtog9MB7CAJf+Bm9XfoL5mHJuo4fYxzswzMXcaMPTz
	0jgRUV88RDO7pP/qspAhSEIcE3pa9kkdTQBxRVhqF+Z/K4Ne7dh+CPghnv8A9cUrhHl9o
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr14684551eec.11.1796738809893;
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm54974293eec.5.2026.12.08.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Message-ID: <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
Date: Tue, 8 Dec 2026 07:06:48 -0700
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
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
To: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axgM71ja7qe_czQG@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 7:02 AM, Christoph B?hmwalder wrote:
> On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>>
>> On Mon, 07 Dec 2026 00:39:20 +0100, Christoph B?hmwalder wrote:
>>> As discussed in [0], this is the DRBD 9 rework series, for
>>> for-7.x/drbd and linux-next, and later the block tree.
>>>
>>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>>> replication, a transport abstraction with a TCP transport, the new
>>> state machine and meta-data format, and an optional DRBD 8.4
>>> compatibility layer. The patches are grouped by topic. Some of them are
>>> large, because they replace most of a file.
>>>
>>> [...]
>>
>> Applied, thanks!
>>
> 
> Thanks Jens!
> 
> Just to make sure we're on the same page on how to proceed: can I
> infer from the naming scheme (for-7.5/drbd) that you plan to include
> this in the 7.5 merge window? Originally, I think the plan was to only
> let these patches sit in -next for a while so they could get some
> exposure, but I'm obviously also fine with it landing in 7.5 ;)

You can't infer anything from where that goes, I just wanted it to get
some exposure in linux-next. No current plans on including it, I'm going
to let bug reports and you guys drive when it should land.

> Second question that ties into the first point: do you want fixes as
> follow-up patches with Fixes: tags for the above, or should I continue
> to send respins (v6+) if any findings show up?

Either way is fine, I'd probably prefer follow-up patches for issues in
the committed series, and then when you do v6 at some point we can
replace the series wholesale with you having folded in the fixes.


-- 
Jens Axboe
