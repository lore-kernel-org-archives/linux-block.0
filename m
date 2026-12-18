Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.187.169.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586537;
	b=ndkHoV8lhLbZyRzrYnjMKjow1D26571+hdTIWG6gYOWuk593VzsPKHd8ogtutlngGqCW
	 cnBa7hBZZP4iG0/D9o7w5FtpV+OwmEad3JFfudUzkHg2/zIK5RllL5I2741D5snJdfJ0/
	 g3bBb4hjx76RExLgLZqPrH9fddSApBT07TQXGX9zyr2YxvCbl9J71IDndU2TK1IfdHA7M
	 RNZyGtaBpraPTkBPN2Ww+DAfTt6Nxo/FLowauSxvGle2n442bwv4ydmcOT44Kci3x0/WX
	 Qk80JZ+QZwcLYdW4fV3p83LTquoPG5mU5oDu9Mw39ZvddQDfcx6ddWLNi8ffyj0FJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586537;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Cc:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8Ny/CRyxr7hO9GC8pAwfhriwLcWiR2AFVvan8E1CNkI=;
	b=p0K0C44ph4Asx5Vnd8X32g65ZlH9MJDve6i9WyYMoZROXFOv7/ixtMoE5msZqMXTCxP2
	 SW68Vy6fgQ9u89jJ/w+wTrH03J2lsk0Ld/7R3u8mYMAtkBog0FztB7xMB5ANQ+V7PAWpA
	 096+yw5Uz/4SAc9jv/ZuRoj35negl8dzJ6B37+uo9di23gQQZiuShnVDdUCcm0+pCo+kf
	 FOFsplV+kWQ1hKlSoPPzJZVOH/teX/PaDKcWeVVU3duOa7e6y5NaRot6qikK+Y87WcpjR
	 qzLpfl3HNqc+r73csf1RXfUqA1KCeSroIIi69QYuVZ1XRIk8tsF7ixdrIdHMkTI1lfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hogyros.de;
	spf=pass smtp.mailfrom=hogyros.de;
	arc=none smtp.remote-ip=185.187.169.70
Received: from psionic.psi5.com (psionic.psi5.com [185.187.169.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DB8606A32E;
	Fri, 18 Dec 2026 09:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19DB8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hogyros.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hogyros.de
Received: from [10.70.30.207] (222-230-65-153.east.xps.vectant.ne.jp [222.230.65.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by psionic.psi5.com (Postfix) with ESMTPSA id CD14F3F123;
	Fri, 18 Dec 2026 10:35:23 +0100 (CET)
Message-ID: <5f9b0e20-7e36-4b85-971c-14fd7cc41bb1@hogyros.de>
Date: Fri, 18 Dec 2026 18:35:19 +0900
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
To: Stuart Summers <stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-8-stuart.summers@intel.com>
Content-Language: en-US
From: Simon Richter <Simon.Richter@hogyros.de>
Cc: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 linux-pci@vger.kernel.org, iommu@lists.linux.dev,
 linux-block@vger.kernel.org, linux-mm@kvack.org,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com,
 Matt Roper <matthew.d.roper@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
In-Reply-To: <20261216215837.89235-8-stuart.summers@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/26 6:58 AM, Stuart Summers wrote:

> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> with no IOVA allocation or dma_capable() check. A client with a DMA mask
> narrower than the provider's BAR bus address is handed an address it cannot
> reach, and silently truncates it.

So, I have a weird example that is largely hypothetical (and definitely 
not a blocker) because I don't really have a 32 bit P2PDMA client in the 
same domain, but maybe still worth looking at in this context:

My machine has an address translation for CPU->PCIe like

     /
       #address-cells    2
       #size-cells       2
     /pciex@620c3c0000000/
       #address-cells    3
       #size-cells       2
       ranges            02000000 00000000 80000000
                         000620c0 00000000
                         00000000 7fff0000
     /pciex@620c3c0000000/pci@0/
       #address-cells    3
       #size-cells       2
       ranges            02000000 00000000 00000000
                         02000000 00000000 00000000
                         f0000000 00000000
     ...
     /pciex@620c3c0000000/pci@0/pci@0/pci@1/vga@0/
       reg               00030000 00000000 00000000
                         00000000 00000000

The "ranges" property is a list of (child-addr parent-addr size) tuples, 
and PCI uses an extra 32 bits to encode the BAR type and device address, 
that should explain the format.

So if I interpret this correctly, that PCIe root complex decodes the 
range from 0x620c000000000 to 0x620c07fff0000, and generates 32-bit 
(3DW) addresses on the PCI side, from 0x80000000 to 0xffff0000. The 
"pci@0" device below that then provides a 15 Exabyte identity mapping, 
and so do the other PCI bridges below, which I've omitted.

The "reg" property on the actual device appears to be somewhat garbage, 
it has the correct bus number (3), but no address or size. Presumably, 
the firmware leaves it uninitialized, and after Linux takes over, the 
device tree is not updated.

BAR0 on the VGA card is 04 00 00 80 00 00 00 00 (0x80000004), so a 
non-prefetchable 64-bit BAR at 0x80000000. My expectation would be that 
a card that supports 32-bit addressing only would be able to address 
this BAR, provided it is inside the same PCI domain.

BAR2 on the VGA card is 0c 00 00 00 04 20 06 00 (0x6200400000000c), 
which is a CPU physical address, so apparently there is also an identity 
mapping inside the root complex that is created after Linux boots.

lspci shows the expected CPU visible addresses:
         Memory at 620c000000000 (64-bit, non-prefetchable) [size=16M]
         Memory at 6200400000000 (64-bit, prefetchable) [size=16G]

> -	return paddr + provider->bus_offset;
> +	dma_addr_t addr = paddr + provider->bus_offset;
> +
> +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> +					   dev->bus_dma_limit))
> +		return DMA_MAPPING_ERROR;
So in my case, "paddr + provider->bus_offset" would need to evaluate to 
0x80000000 for BAR0, and 6200400000000 for BAR2 for this test to work 
correctly, and accept BAR0 and reject BAR2.

Presumably, paddr is a CPU-side DMA address, which would be 
620c000000000 for BAR0, so provider->bus_offset would have to be 
0xfff9df4000000000. This accidentally works for BAR2, because the result 
is 0xffffff4400000000, which does not fit into 32 bits, but it still 
gives me an uneasy feeling.

Am I reading any of this wrong, or is there a horrible deep rabbithole here?

    Simon
