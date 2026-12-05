Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480300;
	b=I50isP/AK8zSObbgZD/t16yhbbBnCmzROQZDj36GLA/J3vcFAR0Swb6sjZFWLuWjLbjT
	 mjy+xCU44bhXWuop2J5n1jILUFzYCfMtD5wLFRynzf5fw3VNDMFoV1OCn9cHL9gMb0Kr/
	 6a4PEXOgHegcS41edfnrIsMq0r7ajc0RA5c1KE6xNadO8WPlCjcVvq243AgWARheLLZj0
	 5y2+00C57451Wdle5+cualn9YsV49ksU81fhkuxkOFyfU0fPBnwkJyyDgzN29/0ApKdZe
	 jWEDM4Zqr8hqTHZwRa1kxoPSM+FwqBAaZ/SvBwwCp//EnLBmNzZGjHV4dPtDwN7oW1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480300;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=U1JpUsZsvqs4l6SV5H1VMb6Amut+CIYr2Y8XhynLUdo=;
	b=zKOhhy8zTWDIHzhtE0Yeo0QnfswgoAKLvBENkN98zXGvWEsZQyh17IkJmvGUNKHTcQFy
	 FvAUxC4UveJ/J+hqbv1C2DHI/e48Gf/4gGC89b9VvOFMm+nWoAIQKkftUXyIIb0H4xD5W
	 pblwnKnkKs0GJ595IQkDqw5YknNA1JRTZ/kP420yetrTHeX+fRgKs9W0jwoKXrwh3D1NB
	 J5w9p7fGN8cuvcsrayp6CLTP9w9LDoAxYw6rMMSX1M6w1HczR2RJKTm2Sl+r5P5t9XQ+P
	 zvwOvh6+/E6rXtYO5MUHVfLYYnLrGjB/It0kfscIc0Ns3hBOlbEDkNWI9hdiAhRz4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="RNp/dPBr";
	arc=none smtp.remote-ip=95.215.58.234
Received: from mta1.migadu.com (out-234.mta1.migadu.com [95.215.58.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35082606A330
	for <linux-block@vger.kernel.org>; Sat,  5 Dec 2026 14:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35082606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RNp/dPBr
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9G6rgfHdjMFxGGQ1KzStAaBdymIuZ5j9fxhZQB7DRng=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796480298; v=1; x=1797085098;
 b=RNp/dPBrQgOUw/2Kd7a+muO9hEOb7NHPdTLxH547NI1+1FONHDT9jhZDoIICQzYUMc7GAeur
 SV+DKJ9UydNmeNoJqAQgGlAWEKs8hWyoabKcdGq9TkPQfVZH09HosNsBhnM1LDWcvpbfOQkBhV8
 /TKfFwA8b7lDyhMC0rkdJyq0=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a6d0ee70ff0a434f;
	Sat, 05 Dec 2026 14:18:17 +0000
X-Mizu-Trace-ID: a6d0ee70ff0a434f
X-Migadu-Flow: FLOW_OUT
Message-ID: <9e2542ec-53ac-4733-a1a4-f35cf16130ce@linux.dev>
Date: Sat, 5 Dec 2026 15:18:10 +0100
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
Subject: Re: [PATCH 1/2] block: hold the disk while error injection delays a
 bio
To: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261205125510.29717-1-haris.iqbal@linux.dev>
 <20261205125510.29717-3-haris.iqbal@linux.dev>
 <f974c5a6-bdd0-4818-9e36-1071d825aedd@linux.dev>
 <a7da714a-a058-4c6e-aebb-77ed3eba2779@kernel.dk>
Content-Language: en-US
From: Haris Iqbal <haris.iqbal@linux.dev>
In-Reply-To: <a7da714a-a058-4c6e-aebb-77ed3eba2779@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/5/26 15:06, Jens Axboe wrote:
> On 12/5/26 5:59 AM, Haris Iqbal wrote:
>> Ugh. Apologies for the mixup.
>>
>> Please drop the patches marked */2 (this one, and another one), as
>> they were an older batch and they got sent because I mistakenly used
>> "send-email 000*"
> 
> Please just resend a prpoer series, this situation is enough of a mess
> as it is without potentially having more screwups.

Fair.
Sending again.

> 

