Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303494;
	b=4y63WnTZIFuEtk98207hVd6LnwPK+fdFuNkUO7GD1RibBmLAQrPwEV0PQegFuL8hZ6o+
	 MZbzFdWyJi7OAANzqQM8xSWZe4u6uOa49MdgK0mjBYEUU0Oy9QWLGDoMkuBiRBflJoDRT
	 UP0ZvYwBmXeSZDHSTGJV55iC/z3N7mQuxTuzLut8TJbISJQwBDbQt2NeAXae8TAN6P2mg
	 dB/+vJvZzjBkRGC/1IZMhN6f+qjoD5IaqWWF4/HioHsm7XwG+ep1hD+/5StG47yNSgqGm
	 avUSPeWHYuFSNlsRacdlyvwmcf/7E40ksbkfN+FhsZeJz+6/Y0mW3bhe+goambIFhXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Euhqv9ys7RFaFvlAXQqxVUI0zGFNcfVStwKvr9Cvotc=;
	b=ykj7+OxUR7oGK/fAXhLk1Dz+OPUOWcS/UfcNWIMg+H2qyMD893Mok437f6m8GBq3owLb
	 JdF2eF3GIB/57+SZndjA0kSuYu6/fFYLlGDtkqhJFXQqookNeZnq29D37y+SNT1nVQZNI
	 MgqxkQXc3PY5i7IFbFCQgCMbkYeN52mJj8bImNcrcRjHB3LBKyxjTJ2qHetN6HRTV+fzu
	 bLrySjnOg0jqENWhTO8mRIm5B+bdkEMrkRf54f5Sv6151K0zSOJ+oCtqBacZWziTjZFDW
	 DzHpZWBPcVeV6m/RR/GeBcD7zCs8sbsctApRw90U6rVk38hD40VzsWxaw/EDMnvfW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YHOoeqTF;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB46606A337
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 02:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB46606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YHOoeqTF
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso314504eec.0
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 18:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797303493; x=1797908293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Euhqv9ys7RFaFvlAXQqxVUI0zGFNcfVStwKvr9Cvotc=;
        b=YHOoeqTF+plURXlEpP1pCHpIclImdid9+sMJAGc0vZbEHAZ6zXefeuK7d3ZJM245oc
         VObZWae8CTTvVf0DHwq5IRYoIVSUNdEYwGbfyBgSatB5ErQUWhT5yn8BUgWmBs5i9rXR
         HICtpWbH5mRtJf1KtfLwuftUULMW1rbZXHq1kQDOc7GHGDbUX1WLJOZU+//ewCnOVn+l
         E0tNscLo2uzqN3yE1N/BsGZrAgFk1yWINUmPd2w+QSXtSl4GlZyYqkw74A21isPrUXx0
         RycT/5Y3LBl9Xtl1WKtuaMNJ/UEIGTeDlJzb7iNknVPfzvApf2pREG+l4pNsdt8uD6bf
         0eCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303493; x=1797908293;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Euhqv9ys7RFaFvlAXQqxVUI0zGFNcfVStwKvr9Cvotc=;
        b=1vOoOeu+p5rM4095CWY3ii1WzplNv32CZG22l5QpJv4jYencJYkU3gdjlaPMiSbeY4
         jK0E+wvYGTGUyVqTa6s8n7c9sme0dZfWGqZEae8AOrtnxEgWJKQ32WoG2BCFqZVAAH2f
         SaMLfsa11CsOF2W1GpeuW6iQIM9XeuEgHZN9PxdAa+oh/5nITSit/gtLkssHdnXQQ/5j
         AFeWAaPyEFb/+mCt6WNJS5ZPrO+I74dj5syyJM1gwka96mH+tnbPEadjY+hn6myDR95y
         wKQVa7vCH+teuLv+0ebXlB5Zw0DbGjTvMHBpCkVvrI2LsL5IQky9+Tyc/wliZX2jEprK
         y8xg==
X-Forwarded-Encrypted: i=1; AL+hErGbHKuliVzuJ2FxA7jHAuZD6/s5Cs3qOOQtBWMPLrFoTh+q72rTUrgI6GnsIDr/dERjFIJblI5Lj7RnZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEH/t6VnWVu2UPW28PjY9vsPjp5h4dmLx5KkeW9uuVPpta/OSU
	u9HkYC2DR1ucB6OcvREifmR7b8lCotOonKVzx+UiRkYGagLYn3DfPqhkT2Z9i7zhhuQ=
X-Gm-Gg: AZFdTZfqwDYzW7vnO8J7izhmHJokeM4PB1rCuGhueh7DEsBhsGlvJ8wWjof1gQG67ha
	a+ZcWONQnth7gU4Ip1uYVy5lAZbKe2Z0Kf6CezpK9gm4tqSIh6QTmZPyFzaJk9aC67QXaVxqE4p
	XRUjZKsfSFOWhcH4nsyj95dFjhqYT8EWodyavFD826jP8eQU1i2mZ6yao3B6Vm/rKFZAYWWbBgN
	eUUa6R0dMyS9tIfyLDqrT9OmSgdws82puUVZZmyc+pjxRbPapQRFN6Y/5xGzhFPKdGrDSIdCGDQ
	eXk2DMWCjkofZtc4oMEgFpLzyKQmMRw8ATkqxs+xtX4gG8bDa8okQ0COn15A05BlkFRqMLdmtP0
	cWl99MH3kB8XK8wYbbCQbmBvPxSyfIRUcVwykExoCYqFAXdDEy/6mnZUEq/yic3Q88sdldqxXGZ
	iiPbYZvcKeAji3R0iiF2PGdG3S6ausRNGnrMt/0BlGpyV0XgHG2B7fy7ptXPxu54J1jU+OpPBLK
	dViF13JMEgy9MIFtGE/VyNC7rcKNbnlzI3YdXp0SpBzFlvBLzi+gTz90wlM5Q5lxyw5rKgFBEeI
	fD9cxZhPnKTgaDduVinvuZfeS+KXKFFDqB/sZsSQdNJsjnKAD17prLjAb35J9KMTlsMTz/g5sHQ
	kfvMS68W+kvAV4es+eRMWu1VKn3KTpI9+iq/bhMahOU7XaExHyA==
X-Received: by 2002:a05:7300:a54c:b0:36f:4981:da16 with SMTP id 5a478bee46e88-389fc962701mr9675935eec.25.1797303493007;
        Mon, 14 Dec 2026 18:58:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm1304354eec.26.2026.12.14.18.58.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:58:12 -0800 (PST)
Message-ID: <bb353742-4340-4b35-815b-60673ba7edae@kernel.dk>
Date: Mon, 14 Dec 2026 19:58:11 -0700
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
Subject: Re: [PATCH] block: warn about and reject a sub-sector discard
 granularity
To: tongzhiwei <tongzhiwei@cmss.chinamobile.com>,
 Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>
Cc: Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>,
 Christoph Hellwig <hch@infradead.org>, dm-devel@lists.linux.dev,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
From: Jens Axboe <axboe@kernel.dk>
Content-Language: en-US
In-Reply-To: <20261215025224.1021-1-tongzhiwei@cmss.chinamobile.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 7:52 PM, tongzhiwei wrote:
> NOTE: this commit is reviewed and worked by LLM and human.
> 
> NOTE: verified statically only (git apply, checkpatch.pl on top of
> v7.4-rc6); not built or runtime tested.

Ask your LLM (or tell it, rather) what a good commit message looks like.
Both in terms of this kind of stuff, which clearly belongs below the
'---' line, and also in being concise in the commit message.

-- 
Jens Axboe
