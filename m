Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115882;
	b=etLGVZLM/kO/2NYesqbFDlLPk1ew9I4+y40e99FYm7nuOSo7ig72KylV5fWpKS/dikdz
	 HflLnLanIoFNmjVqOO3EbGuQm790rb+8l1hK8N6jwnZljhxJYwhtfPrSYhudHku4tpb7L
	 ZzxUC+S8M+gRsiug8Qq9ttszVUw9nsSvIhbi4FXH2fHTg5Y6mFumxikmAqtl2c5blEI9e
	 Js6Qw2ozroq6vtZI7KPNRj1psfzctVWcU4w0hGq1+nkuTatW+kHX10+mnx+5i/igXi6ow
	 O7CPQg+D58R5NNezxulozFPCm3iih7IUSQYiGTJxTuWLmDlEQdey0SvRLT3GPG/mucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115882;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=z/Dv15CNV9R/cYnuFgDv5yRYXb9hY1AI4RplqLy73wU=;
	b=lX5mlwKra1bw6xrrtYSsjd89E78NEEPxvTG8ifZ+k/tPBlrQsOdnV44Rtvyl+blgTxuZ
	 L9DNrbrDb8MO1lqBYrRPF0MwCb5jducX2W1J6LrBd8Zo54HLvLYmfrnUw5Ovbi/fu+Ode
	 esMohZFeR/KHzzYtB2fqL04Ssu77YLT6CfbGijEwmT5RsczD/hJNxIYsLOGrXdiPYHf/z
	 z8b+H6cmK/R8HFRdRhOHb4BCxZelNNQK/Z0/4+Tr2zRQBMiGCJTbxpu6Z76Up7vLGissM
	 cXAx5C1BfzOoWkfX12i+kIkoQ2erlXVGVDM2yfBth59paNEKjI4KwDaLs5V96zUgGHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u3IGW3iQ;
	arc=none smtp.remote-ip=95.215.58.79
Received: from mta1.migadu.com (out-79.mta1.migadu.com [95.215.58.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8641D606A320
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8641D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u3IGW3iQ
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wEdXiNu6rxTQJuY+dieiR9/DxQzF2Xov1dEJSoRPVzY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796115879; v=1; x=1796720679;
 b=u3IGW3iQ0lQSE1Nt/cZyja4s7ARxZ7w/PE5q0HvV+j4BWrU91JoeX/BBWL9o2rJD3Nma39tl
 82CpVECq/qKUh3VpMzUHHXM9OTSvnUXiQ8CVz+RybQEQbVYu1/2GV/OLV8XpO/6SXakG1FZtQ6R
 kQzaNVkWwNXF7o2Ck6I3H258=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aedcc49bcf4f893f;
	Tue, 01 Dec 2026 09:04:39 +0000
X-Mizu-Trace-ID: aedcc49bcf4f893f
X-Migadu-Flow: FLOW_OUT
Message-ID: <672d7d54-a485-4e5b-9d5e-d2fd87fe292f@linux.dev>
Date: Tue, 1 Dec 2026 17:04:25 +0800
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
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since
 "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
To: Bart Van Assche <bvanassche@acm.org>, Lu Baolu
 <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>
Cc: 70sp <70sp@protonmail.com>, Laurence Oberman <loberman@redhat.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 Tobias Laas <tobias.laas@posteo.de>, Damien Le Moal <dlemoal@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev,
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de>
 <awSs5Cw3hFkf4O4T@ryzen> <ec36d13e-e4c2-4bfb-8b50-69d4a1628839@leemhuis.info>
 <87b1bbd8-8113-4890-8623-738b19a9cc7b@leemhuis.info>
 <a0ff3156-add0-4f7d-8373-09f95bd7036b@acm.org>
 <2adaf0ef9e1a2fa18590f7d8dbf203c0f7de2be7.camel@redhat.com>
 <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com>
 <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.dev>
In-Reply-To: <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 07:27, Bart Van Assche wrote:
> On 11/25/26 2:51 PM, 70sp wrote:
>> as I mentioned in the referenced regression thread I reported, the
>> patch I sent out was basically an example to show that it works for
>> my use case. I wrote that I don't think the patch is ideal (in fact,
>> I think it's an absolutely terrible solution to fix this). This is
>> also the reason, why I just sent it as a snippet of code.
>>
>> Please take a look at the code before the regression started to
>> occur. It was implemented universally. These vibe coded patches are
>> horrible compared to the original code. We are literally making an
>> exemption for a specific CPU in a place where it shouldn't be. The
>> actual correct solution would be to make a patch which works
>> similarly to the pre-regression state.
>>
>> If we are going to merge something that is made by a LLM we should
>> at least make it good. Ideally made by an actual human.
> (+Lu, Jason and Joerg, signers/reviewers of the patch mentioned in the
> Fixes: tag)
> 
> Is a better solution possible than the patch "iommu/vt-d: Disable
> superpages on Haswell with integrated graphics" I posted here:
> https://lore.kernel.org/linux-block/ 
> uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf- 
> TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com/T/ 
> #mc147f250c5356e3742ab3d30ccf6b4a3a8c4196b ?

I noticed that there is a similar fix here

https://lore.kernel.org/linux-iommu/20260929151832.80069-1-johnathanc@novasilicon.dev/

Thanks,
baolu
