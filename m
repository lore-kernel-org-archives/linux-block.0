Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608661;
	b=aEJiVhxJZaAaKmAQLS3XeqpZuAuPRUNQgpwZvabvZdpjqqdOAJXrNwIb2Pr6UkDNJZ3Y
	 P4l4RzeFls6qwFTps/xKMMnsodm7VZgCCpTVEdrnD/oaeyr0NwWMppOruMLRsqcNfLYqI
	 yg5fRDVhQD6Wv3ZwizZ8cr6FTF2R9Hx2G3VFaGEbU/S5Fn9sGdtcyO5yYks8C0sDaw9yX
	 7HlRatKgdDloAzBbDbkEPLyu5Jxn9yHO1xGCwmoh09ghLIN14l2mTitqG7b/g8TgS0yFT
	 ard/PFV7cFcc9rX491++oiyBWHuUaJOFn6ML/B/TDksG25lo5MsKvBT8dGLcz0aFh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
	b=oJhXjfFTfgHsDaNqwdyv4cLJg/tRxVwqbtLxb5Ub7XDZKtbOhxcLhnQfY9wafAUj1bMZ
	 gqYBHxvD8KplLTbqU8pRsU/LtN8OUGp8Oc7s4WjqYYFdMv5BGhfJzP8kPvFNf3quSFlnd
	 EiWhQQaZbbQYkSwFwTN4jZZ13bVLID8Zm3jxxRbiqbBQs0jzJk8MInbAm5t1GQ1fj2H+4
	 Rn6UdNuMUPjJkklVCLlZUrJTRXEnzMuy++ZeYwAvCf1grUCqLZWSZiJK/RHmmYl8MiagH
	 P0btXmsLZ0oZCou8A9yhp9a8jozT+UdQ1G982TZckOo/Y2BhEKSeL66Dydm7FPTVJ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Lco3ZmeE;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF95606A32D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF95606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Lco3ZmeE
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-50efcbd93deso797515fac.1
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608660; x=1798213460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
        b=Lco3ZmeEXMieTpYwTXppvk1OvdfTdgfBCzUjQ4QlkHUc4wQ231rvzjo1w0GYfDFox2
         F9fKi1VrwlhNLv5CZk7uKVmWuBtQfjez13tFJ9O5UyzF7Q85/O0MNxrEyGa/kjsdhoiv
         lqBi3c7Cyydiec0YgLLaGTsmHjs964cKkV6ODyRItE/ih9BggHrWnLgpoP8xv5+rl1ia
         6KMgFVISIsI9XeDayzizX9bOzhG4X3xUX5DzlnCuHhUr9O59xAgnaulvMXitljiszil9
         dFLq6PiOIvK4QhHjrfqDpnWBqi1aWKE/Po6jLZa4aw9K6GxqaIvr3H/+fU+bEf2Vnunb
         r3hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608660; x=1798213460;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/2EoNQQzv6Byz1wbG5YkfNGXC2Qtcu9ztabEHFx2bA=;
        b=AhLRPJ2I5VlWT/o8fAmsw+0ZhIdjq3T8F6lOe3KDgg+TnA+sgTvJmnBuaM9Qt/LFp3
         qW4M0NXz28Zean1B0/oM180Y3DhFrynbEuy10F+BPixw9zjWjgyU42Kf4pbDvTSGcQsJ
         D/v6cfP5C8As7ZE1fwIM3NuIITj+BQnFfH9zLjax4kQXITH+j+is9jo2GZLNBhKlp1oy
         H6JO8NoSn7rrWfJD55BhVEReIfDFqzJCcefY0vR0mdE4uA2Ixq7STDd2KOgK2oBHqLWn
         pwwbPjikdUbLabn7VoH99+/4EWSU38KFLIb8ALGOelN7N7kAy3c5hnxYarnHESp4VGE2
         uwWg==
X-Gm-Message-State: AB4q+uHfJLSFBJGItsDSq9N2cVjn0PgfWPUcddgoefEUgx0oejWgcgEC
	hWazp2HJnaXaV4Ln9o+f/8PStmNOnV4db2WdetjFDjna7tz10Av3upUPJn79X70dMOM=
X-Gm-Gg: AZFdTZc8ka97toh17hjAfnmBQUf8MKB95MYli9P1MmYJoOcBrSeMH2cRBCasiCTzi+R
	5pkXASZYBbKWZGksIEaL0VSzkvuRT6CR8V1KqGH24j1U8BGRFOmQ8jxkBC+aIlWtJ1sSh5vVhve
	LusKKEK4ZpJ9GLbJ3kVieXKvqBcT1OdrhrKV0rP3s8qJbJhs4+BeVM+R55VOJ/hv7uTcIWLsBsE
	1se3/xbnX5DnHHoAg3Bb6m/SR+3i+EYz55eBY1i2Gd7OftEyOPskxTizqJDRVncaMwsYaQ2jhLO
	RVK7N13jLGulI56spzjIcDcUG2DmxZNTTBe07A9zvkAnKmjlid6Vl1ATRizin9tFTeMqpMtvuyH
	QOXkryTiiB0Y9U32qHeRly79SmJux27s/6FHfgis/aIQ9LEVbSxIaM2q4ua5PstVjIFOgdxZNfp
	jv14TyjIaFCO2vTM/UCtup3jZjrzRA+fC2w/k2Ohb42Dm6849vYydqMuJA1W0lAH/OS9cBVskSm
	PH2VuoKs3hwXBnnYd/zaR19QIC0QuZ3AJ7aXHjZAywZ+avyIyqU3gXcFHRvcql4FCVO4/z1hhbd
	BJkQYQKQfzXINbRU3mk7le9JXPuL9N+31BEjiAvy1liCN/4w1QAwGzgEuLh7wgoUsEP6KvvdbZ+
	VA6BV0mPrCiL9O5o4mKiUM6nElgU4w5Q5/nphgS8+BjjdXWGYq8vfiUifm5sQkCpe3vV4
X-Received: by 2002:a05:6870:3190:b0:47c:f23c:31ff with SMTP id 586e51a60fabf-50c8d17d423mr4603217fac.11.1797608660420;
        Fri, 18 Dec 2026 07:44:20 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50af7968018sm6467399fac.17.2026.12.18.07.44.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:44:19 -0800 (PST)
Message-ID: <4d8534e6-46af-44b1-8a15-39a75a9a4db9@kernel.dk>
Date: Fri, 18 Dec 2026 08:44:18 -0700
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
Subject: Re: [PATCH] block: don't take i_rwsem in blkdev_llseek()
To: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>,
 Tian Xun Ng <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?=
 <contact@tobast.fr>, Ilya Dryomov <idryomov@gmail.com>,
 ceph-devel@vger.kernel.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261218080359.19123-1-frederic.nass@clyso.com>
 <6e9428cf-632c-4546-ad13-d2c4f2ce3ae5@kernel.dk>
 <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFgQXt8x9cFFNYbzDEPFhu6v0Z44+bA=nzsJ-6VJjW-VRB=JVw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 8:02 AM, Fr?d?ric Nass wrote:
> Hi Jens,
> 
> What follows is an LLM response to your message.
> 
> On Fri, Dec 18, 2026 at 07:00:18AM -0700, Jens Axboe wrote:
>> What follows below is an LLM review of the patch.
> [...]
>> The last sentence doesn't hold for block devices on current kernels.
>> Since da06e3c51794 ("fs: don't needlessly acquire f_lock", v6.15),
>> generic_file_llseek_size() only takes f_lock when
>> file_seek_cur_needs_f_lock() says so:
> 
> This was true from v6.15 to v7.4-rc2, but it no longer is. The
> condition quoted in the review was the wrong way round in
> da06e3c51794, and that was fixed by
>
>   1448959fe3d0 ("fs: fix the SEEK_CUR f_lock condition")

Agree, problem is the for-7.5/block base is -rc2, hence it doesn't have
that commit. Not an issue once merged.

-- 
Jens Axboe
