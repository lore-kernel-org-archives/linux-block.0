Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624085;
	b=zXum/mPsFbGQYjxXS7+1XLdLuBRgfYDvHZw+/zSnIU/5p/lwjn8V56gkidgq/qDaTQd9
	 YQTkf/o2k+CTQspz4Xo7OeE0D6MAuIuxV2uW4gUemJYvyIiDm39qhDmU7da2Ue4y5UPZs
	 TApPJXbkQXrtiVccOo47GZ0TAQtjm8PxAdx+gZgzny40SmUkfXhuvT7jmOW+FbKX1DW5i
	 smGZENOGOEsMwdE1cHRUMA/TXt2e7wSdCbAhhR95rxC4521zxATCc3QFkD0wFcrQoENRK
	 R2Y2FR0rUqAxlVW8tkyy+qSr3Ww9fJXVAB5hA/YsYwekVM3Tcuvxhn0/6SNsUbvpCcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624085;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dNuHj+MLAgjKs/62BjkkutGmXR0PyFtnXZErmwBVMOY=;
	b=xIN7Pgxi+IjR5cR7gayP0V4250+WobH0gbz5/eSihs+/D2himW9OZqHsnEiASMaNUGSL
	 XnLCn5gBOjrbhwLUEMwcg8+9D/dV6cJxHN+zhnE6yjmSQSsHU0xL9e47CyD6vH2lUU6gi
	 2XqJb60YH+zruEQtn80AO/X2cM33sVNNgL6epypSDt/LDEl6m6x6gTFyNV0TFZnbbrVaV
	 gLZTTsIixNude5S+EUxYENRrllU5rlVMu8/vi5vhb0z60VHICDzzgJ4WnwPPPLFl7FvL+
	 s0Cr/oJcj+tzyH+k7WsdudYmJsKh6QujnQ4XmyrWTNzSTtN7sTzL+khGkweUyz+HiPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZdxhqDbP;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D18D606A32E;
	Fri, 18 Dec 2026 20:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D18D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZdxhqDbP
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DD0E31476;
	Fri, 18 Dec 2026 12:01:19 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C6D073F86F;
	Fri, 18 Dec 2026 12:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797624082; bh=PlwHBR61pPchykL3uyi4nC1x7TGp+arF4KCdbfjGgsM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZdxhqDbPlVWre0ekbN4NRmJF3lFVopMPDcp2buX/SWELAngTaMSm4QRIk22XtB52k
	 BWw4rjcNfFFjfLmfoDVWLsEyzgcohkSI71soUtbWvcW8H90IqRYHy9kxNmvxpr10Bi
	 nLc8Yyaut3Q2G3RjvK9/H7DQ89l+6/dwYuZosrMQ=
Message-ID: <40aa2e2e-10a3-4a61-b77c-555f8ec1c5ac@arm.com>
Date: Fri, 18 Dec 2026 20:01:16 +0000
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
To: "Summers, Stuart" <stuart.summers@intel.com>,
 "leon@kernel.org" <leon@kernel.org>
Cc: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
 "Brost, Matthew" <matthew.brost@intel.com>,
 "helgaas@kernel.org" <helgaas@kernel.org>,
 "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
 "Roper, Matthew D" <matthew.d.roper@intel.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>, "Yang, Fei" <fei.yang@intel.com>,
 "Tauro, Riana" <riana.tauro@intel.com>,
 "m.szyprowski@samsung.com" <m.szyprowski@samsung.com>,
 "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "lukas@wunner.de"
 <lukas@wunner.de>, "linux-block@vger.kernel.org"
 <linux-block@vger.kernel.org>, "Vijay, Anoop C" <anoop.c.vijay@intel.com>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "jgg@ziepe.ca" <jgg@ziepe.ca>, "logang@deltatee.com" <logang@deltatee.com>
References: <20261217184021.GA2764435@bhelgaas>
 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
 <20261217210258.GE32164@unreal>
 <e4388e09c3e088f070f2abb99eb4dc49e235cd6d.camel@intel.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <e4388e09c3e088f070f2abb99eb4dc49e235cd6d.camel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 18/12/2026 6:29 pm, Summers, Stuart wrote:
> On Thu, 2026-12-17 at 23:02 +0200, Leon Romanovsky wrote:
>> On Thu, Dec 17, 2026 at 08:33:41PM +0000, Robin Murphy wrote:
>>> On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
>>>> [+cc other P2PDMA and DMA mapping folks]
>>>
>>> Thanks Bjorn.
>>>
>>>> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>>>>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address
>>>>> directly,
>>>>> with no IOVA allocation or dma_capable() check. A client with a
>>>>> DMA mask
>>>>> narrower than the provider's BAR bus address is handed an
>>>>> address it cannot
>>>>> reach, and silently truncates it.
>>>>>
>>>>> Return DMA_MAPPING_ERROR if the client can't support the
>>>>> address width
>>>>> requested.
>>>
>>> The general principle seems sound, however I'm not sure what the
>>> current
>>> expectations are WRT whether devices with significant DMA
>>> limitations are
>>> expected to be supported for P2P at all...
>>>
>>> [...]
>>>>> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-
>>>>> p2pdma.h
>>>>> index 873de20a2247..942674d9c058 100644
>>>>> --- a/include/linux/pci-p2pdma.h
>>>>> +++ b/include/linux/pci-p2pdma.h
>>>>> @@ -202,14 +202,29 @@ pci_p2pdma_state(struct
>>>>> pci_p2pdma_map_state *state, struct device *dev,
>>>>>     * pci_p2pdma_bus_addr_map - Translate a physical address to
>>>>> a bus address
>>>>>     *                         for a PCI_P2PDMA_MAP_BUS_ADDR
>>>>> transfer.
>>>>>     * @provider: P2P provider structure
>>>>> + * @dev:       client device performing the DMA
>>>>>     * @paddr:    physical address to map
>>>>> + * @size:      length of the range
>>>>>     *
>>>>>     * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR
>>>>> transfer.
>>>>> + *
>>>>> + * Such a transfer bypasses IOVA allocation and DMA address
>>>>> translation, so
>>>>> + * nothing else ensures that the provider's bus address fits
>>>>> within the
>>>>> + * client's DMA mask.
>>>>> + *
>>>>> + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev
>>>>> cannot reach it.
>>>>>     */
>>>>>    static inline dma_addr_t
>>>>> -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider,
>>>>> phys_addr_t paddr)
>>>>> +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider,
>>>>> struct device *dev,
>>>>> +                       phys_addr_t paddr, size_t size)
>>>>>    {
>>>>> -       return paddr + provider->bus_offset;
>>>>> +       dma_addr_t addr = paddr + provider->bus_offset;
>>>>> +
>>>>> +       if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
>>>>> +                                          dev->bus_dma_limit))
>>>
>>> For PCI, bus_dma_limit almost always represents a constraint of how
>>> the host
>>> bridge is wired to the upstream system interconnect beyond; I don't
>>> believe
>>> PCI bridges are allowed to truncate addresses *within* a hierarchy
>>> so I
>>> wouldn't think it applies here.
>>
>> I got the same impression from the spec: only the requester's DMA
>> width
>> limitations matter. Bridge doesn't mangle addresses and transfers
>> TLPs
>> as is.
> 
> I had replied in the earlier comment separately, but are you saying we
> should expect the device (and device driver) itself to handle this and
> make sure to vet incoming addresses that don't fit? That's what I'm
> doing in the prior patch in the series here, but I had intended that
> just as a stop gap to get the hardware working while we discuss this
> one.

What I mean is I think we only need to consider dma_get_mask(dev) here 
and can ignore bus_dma_limit. If we take one of those systems with only 
32 bits wired up between the root complex and RAM, and plug in a 
P2P-capable switch with two fully-64-bit devices behind it, nothing on 
the PCIe side should prevent them from still sending full 64-bit 
addresses to each other. Even if one device can only do 48 bits, that's 
still likely a lot more useful than both being over-constrained to 32.

Certainly bus_dma_limit _can_ be assumed to apply to the 
PCI_P2PDMA_MAP_THRU_HOST_BRIDGE case, but we already treat that as 
regular DMA so it should be fine. It's also true that there may be root 
complexes out there that can't actually do internal P2P and would rely 
on bouncing transactions off the system interconnect back through their 
own outbound windows, but realistically the only times that seems to 
come up is when discussing interconnect errata wherein doing so would 
risk some kind of deadlock, and if we did want to support it then 
strictly it should probably be somehow detected and treated as 
THRU_HOST_BRIDGE anyway.

>  From a spec perspective.. I'm looking in the 7.0 spec. I don't see
> anything like that either. There's an implementation note (generation
> of 64-bit addresses) that says "device drivers" must ensure this. We
> could argue that means the previous patch does that. But also.. it
> seems more robust to me to do that in the common layer so it applies to
> any device that does what we're doing here.

Right, in general there's not a great deal we can do to "ensure" that 
any given BAR is P2Pable, when the PCI layer assigns them long before 
individual drivers are able to publish their DMA masks, but at least 
cleanly failing any attempt to give an unreachable address to a 
requester is the next-best thing.

Cheers,
Robin.
