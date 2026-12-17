Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540355;
	b=OmtAI2dr8IMpz7aX5EUD278jKrXViG46Baugt7yHH3c7nd0Kwx87Zyxai/iUqDK8KOrL
	 r5IezWfltNECvrV7RcEA25U7NhkTZqS4n/RjuM09wrZ5Spl7mdJRPOYhOg6/jgJzlIauL
	 fM+67xxHYbcB3p9O5e8O+VbE5rS1ROd1aMQf4+QVZJ7gn21dN8tCCSYJu7j/vf7LxnK0T
	 VdTrIhmzylqzxbGxy3AKgI2OhiNJ7IRnEm4WHeYXjrsx+xq8ENI0gP5aiA5AIS66MXVHM
	 bP7SqNfbz0AiwndB6WXjDJAfwvykprO6WenSsR5vrcMmVLaYFo6W8ODNUoQKeD8fGxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540355;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qobEsKClCSbbAbobTCyYIgfXBLkdE2F38MaPzmshDOM=;
	b=YEiIY7rKkU6hd+/veAZCGj45ZtPZuk8kHZh2qTEMtmpoENVibtwKizCJZKnenYoN3fq0
	 UvUC11nj8ExM2ufas9FzM3LYaqatEQSWGNPLDSb89dqwmc+9MpokuFcGbokIPW3BHM1yx
	 f7iWQyREr58j2b0m2J94lsl8dvuHLHin77RCNDsUzOfv6x687c07PpB2/kARdW1TpZPmX
	 sVd7MGUXywpPAcKaM5W43RBn04vaVvi47cIN4GdUMJi4nw/AUVJVp8SBlCJQzqVy0hLQW
	 Z/gGCCWEBL5LE6G+6P/TUjUBCMpIOxENbSnzsrfcyuCFemYJrZbkvdU1SE05ydmTHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cpYVqo9U;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45F87606A323;
	Thu, 17 Dec 2026 20:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F87606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cpYVqo9U
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A6BC0143D;
	Thu, 17 Dec 2026 12:45:50 -0800 (PST)
Received: from [10.57.33.50] (unknown [10.57.33.50])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8A2163F628;
	Thu, 17 Dec 2026 12:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797540353; bh=BmUN406mXjehgXrzwyqPN8EvTsSQSKG2WAzhuHfBM+Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cpYVqo9UBCQ5fwhK84M7AVgu/UUdFvJtE685/9RA1+Y9kDDPUEiT/7nfMc+J0ttro
	 LWXk47BYKSt8NkoXrUF4JzkZIYGmot5eb/Jrt72bEhvMe2E0HH6lq5NPqFO6RBMtDZ
	 f0rh6/+bASUJv3xZxqxpGdr0Jk2tdiuO6iat15+w=
Message-ID: <e358830e-9d52-4caf-8d76-468a7501e05f@arm.com>
Date: Thu, 17 Dec 2026 20:45:48 +0000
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
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
To: Logan Gunthorpe <logang@deltatee.com>, Bjorn Helgaas
 <helgaas@kernel.org>, Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Leon Romanovsky <leonro@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
 Marek Szyprowski <m.szyprowski@samsung.com>
References: <20261217184021.GA2764435@bhelgaas>
 <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-17 8:27 pm, Logan Gunthorpe wrote:
> 
> 
> On 2026-12-17 12:40 p.m., Bjorn Helgaas wrote:
>> [+cc other P2PDMA and DMA mapping folks]
>>
>> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
>>> with no IOVA allocation or dma_capable() check. A client with a DMA mask
>>> narrower than the provider's BAR bus address is handed an address it cannot
>>> reach, and silently truncates it.
>>>
>>> Return DMA_MAPPING_ERROR if the client can't support the address width
>>> requested.
>>>
>>> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> 
> I think the changes make sense to me. I have one minor nit below:
> 
>>> +		case PCI_P2PDMA_MAP_BUS_ADDR: {
>>> +			dma_addr_t bus_addr;
>>> +
>>> +			bus_addr = pci_p2pdma_bus_addr_map(p2pdma_state.mem,
>>> +							   dev, sg_phys(s),
>>> +							   s->length);
>>> +			if (bus_addr == DMA_MAPPING_ERROR) {
>>> +				ret = -EREMOTEIO;
>>> +				goto out_restore_sg;
>>> +			}
>>> +
> 
> I'd personally prefer if bus_addr was declared above the switch instead
> of inside the case. Really, I try to avoid declarations inside
> functions, to help reduce complexity, but this function has a lot of
> variables declared all over the place already so maybe others disagree
> with me on that. Still, not adding to the problem here may be worth it.

Yeah, I don't think the extra variable is needed - as long as we add the 
check after the sg_dma_mark_bus_address(), then it's fine if s->address 
== DMA_MAPPING_ERROR, since the error path will do nothing with a "bus 
address" other than overwrite it with DMA_MAPPING_ERROR anyway.

Thanks,
Robin.
