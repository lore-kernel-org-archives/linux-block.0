Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929045;
	b=dfsbzSAW1RsIqX6FNrZ834e1iElN3A56+EaCYYoqMPSkcNgImsWgxKSvQ98RR9iheVx6
	 0vaMo+kWHF4R9kl/OY3Vpp3GVoDyMLP7fKaRzGkIqWt/sRd34ukDfzM1aPRI75DTbJqi9
	 GcNVfhYajMjiOHnyOgFljC2n/UxPrYKJ1siW2fRzL3G7n8uINrbqpaeGAzQvAt7NN5UNF
	 y52yo5ReI81daw7GjekbKjG1WMrq9nVdNKUK2yrc7OUR4wPQziSA7kgbO2AfG0h9TElGC
	 WpmAULSdH7V7u5wiFL8m6nNUERTRlBJcI2eyfRurFt3Ex8qFh5ZrJgsedH6mnzljnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929045;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/UqjCMDdWXQqjE6olZqBYkpVe2XiL2TwHePVxA9PDl8=;
	b=Gnb8DlUqKtf+NE2BpHIGanK73srmCEL4Pvpax6l7uU1ciRNhrtlW+3A9ddtv5HqO1oin
	 7FOJ4mOLYQSEB2gSzKp60j2zxNjnjcA7IAZ2+hZD6DVkKqY3z/zU5H3W4GTZ1pG5B05Qt
	 doLyxT0NBfAS/TSbY41tX6hT1oOgMTNraHE5qbRGT85bXSY4br4bAhtwq2iJ2JB+9965a
	 qZJYQUQwfI7CR6n93pi+XDOWRqAr5g0MOCsvYfMzsH6F59xlVW6OKG7oatKG9Qtfz+rue
	 EioP1SahB0cFSg/lTjYX07OVttspMBRpeXYFZ0anHmS7zfbraZrvsaaA0cRYdWsv9jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxJP5A10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9BC606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 08:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxJP5A10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A81AD1F000D9;
	Tue, 22 Dec 2026 08:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929045;
	bh=/UqjCMDdWXQqjE6olZqBYkpVe2XiL2TwHePVxA9PDl8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nxJP5A10jHFuZZTQohPlLl5sMLAmzvhDbVyU6U5lPutIykhW7M+2Km0ZV25DpTVAk
	 7DR20LquPkTFGCT19ZyP2ZfjvD7QezuRAqanUaZjmmTL9h97+KPheVEYuPt8RKJFXg
	 3zyC9QiyJXMJTlVXnrz9hkGKj6XTz/NgrxWJpzk4oyEUa640Bho/PXgC93beEcG4i+
	 6INGIT+Jg79QkV/bpeCoo7qcqO8dEOBeFWS3PzxVXbu48O9qaan1gvoetn++Fk+O87
	 35WmuiscjSCgfkSTifiN+9bh7YLOsAbAMGktMmX+OEx9B619/Qr7q3lIi5AHxPD9JF
	 dRgDTb3OTlHRw==
Message-ID: <e78b04b4-7d1b-47b9-b7dc-2c177cb9b117@kernel.org>
Date: Tue, 22 Dec 2026 17:44:03 +0900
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
Subject: Re: [PATCH] block: prevent merging of zone management commands
To: Christoph Hellwig <hch@lst.de>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
 Lingchen Kong <klc666@csu.edu.cn>
References: <20261222075026.182352-1-dlemoal@kernel.org>
 <20261222082731.GA12499@lst.de>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261222082731.GA12499@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 17:27, Christoph Hellwig wrote:
> I think the subject is a bit misleading - this prevents merging of
> all opcodes except for a small opt-in list. 
> 
>>  	if (rq->cmd_flags & REQ_NOMERGE_FLAGS)
>>  		return false;
>>  	if (rq->rq_flags & RQF_NOMERGE_FLAGS)
>>  		return false;
> 
> The checks could move into the switch below because they only make
> sense when merging is otherwise allowed.
> 
> But we should probably refactor this to have a well-documented helper in
> blk_types.h next to the operations that does the mergable decision purely
> on the opcode that could be reused in other places as well, and then call
> that here, and if true the flags checks.
> 
> And I suspect we also need to use in the horrible spread out other bio
> based and scheduler related merge decisions, but trying to pinpoint down
> all that logic keeps driving me crazy.

Actually, it is not that bad (I checked it). The inefficient stuff in there is
that non-mergeable BIOs are no cought by bio_mergeable() as that one only checks
for any of the REQ_NOMERGE_FLAGS being set (REQ_NOMERGE | REQ_PREFLUSH |
REQ_FUA). So for non-mergeable operations we endup needing a couple of function
calls that are useless as they fail to merge.

I will send a v2 with your suggestion and we can cleanup/optimize on top if that
sounds OK to you.


-- 
Damien Le Moal
Western Digital Research
