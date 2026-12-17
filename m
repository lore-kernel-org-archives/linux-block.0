Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541383;
	b=1ztsvQqbSRc966kSdSGP2eXap3WmuZ/95zGgPk6oL8NN9wHTKwvYE++KHcLoptF9QcHl
	 6etgswcBaWFrB5Vx+XadnI8mt/nIAkRWcduu9J5P+ByAzgmN+2SL5ewYh/sTbyPoOvCLw
	 2eWfSAvOplkdjtcxhOOMx45M6Y9j+SFaKE793iEWXsmc8ppbgZEaJEM0MHxM64cEtduJ8
	 waQmZvsd38n9QB+bZrttKD9Xxrglm6bktyarbaFfd6FrKU/tU0mn++C0Z37Wyp8Rd9MDq
	 NEUZeS71nES0hVVi+/Mv1gy9GBhX25wKw+8WflzRyb52/XpAF3D8D2Ty2ruAtnY8oAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541383;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=73KnX3hsfY4m1pwFWa9dJgGHfVW3VsWdbahyR0XJA2o=;
	b=ysrjunmVuOwEA3euMEgLTiT7lXitKja6f/4bZ91yz5ng7yJ7A5CmHFq5i+P0fv/BTfbi
	 aSB0uOjbCfXj81vlh9bo7xrXNaS/WMiRxYntVBVfK4YQxfLE0n5j/Ya2R/KzBnVQoM6jK
	 OlbHUTgkBSxC8kwce8xDix41G2VQXdvdz9dICiM4V+SArLvYQQwTFv2BNjXeRVMAGpzfR
	 1nICxRRTbmqJld1Pxc3bFj7ujtDJ0hFsdEF3Acvpn+DneZE698HmF2ClUh1g8kmiZB/sh
	 GQUSZCFyUiPTLm1zRwuDAqaLmnMzKTBZfYmPvaWJPjzL/OlKkgFm46uiOzOpq0ueDGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcuiFd5L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9704606A31D;
	Thu, 17 Dec 2026 21:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcuiFd5L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F941F000DA;
	Thu, 17 Dec 2026 21:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541383;
	bh=73KnX3hsfY4m1pwFWa9dJgGHfVW3VsWdbahyR0XJA2o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BcuiFd5LXNVQKrjnmck/WNDB3SRYc0FUeCCJTdJDMeUB+Ff/Q0P2ZQ0BTG3rH+Fzw
	 9xPTU/E+cAJg7lKqDqBS0R+UkHPopxc1XwF9TUxN0um2c4TsZGAEmX6ijt9oAoRHkG
	 n50QRPvmgeAAa9c+ew0e5nDB8SgZ44dTU4rT9n2BnIaznwSzrVj1nXussxJFdo0VbA
	 QyIalrTyk7Cg305bO15hLNpTbYTbM3ATfZrSQ2t3EpZU7Ou8R9rYPF2wG8jfX0GfZx
	 +2BziS5/loEJhgCgl4Jq8C1xWfJVRNnmCODtBBYnC55IK4AaXKzO+Zw2F0OvsVLibL
	 0V2TShgGWBb4g==
Date: Thu, 17 Dec 2026 23:02:58 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Bjorn Helgaas <helgaas@kernel.org>,
	Stuart Summers <stuart.summers@intel.com>,
	intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-block@vger.kernel.org,
	linux-mm@kvack.org, thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com,
	matthew.d.roper@intel.com, matthew.brost@intel.com,
	Logan Gunthorpe <logang@deltatee.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261217210258.GE32164@unreal>
References: <20261217184021.GA2764435@bhelgaas>
 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>

On Thu, Dec 17, 2026 at 08:33:41PM +0000, Robin Murphy wrote:
> On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
> > [+cc other P2PDMA and DMA mapping folks]
> 
> Thanks Bjorn.
> 
> > On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
> > > PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> > > with no IOVA allocation or dma_capable() check. A client with a DMA mask
> > > narrower than the provider's BAR bus address is handed an address it cannot
> > > reach, and silently truncates it.
> > > 
> > > Return DMA_MAPPING_ERROR if the client can't support the address width
> > > requested.
> 
> The general principle seems sound, however I'm not sure what the current
> expectations are WRT whether devices with significant DMA limitations are
> expected to be supported for P2P at all...
> 
> [...]
> > > diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
> > > index 873de20a2247..942674d9c058 100644
> > > --- a/include/linux/pci-p2pdma.h
> > > +++ b/include/linux/pci-p2pdma.h
> > > @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state, struct device *dev,
> > >    * pci_p2pdma_bus_addr_map - Translate a physical address to a bus address
> > >    *			     for a PCI_P2PDMA_MAP_BUS_ADDR transfer.
> > >    * @provider:	P2P provider structure
> > > + * @dev:	client device performing the DMA
> > >    * @paddr:	physical address to map
> > > + * @size:	length of the range
> > >    *
> > >    * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
> > > + *
> > > + * Such a transfer bypasses IOVA allocation and DMA address translation, so
> > > + * nothing else ensures that the provider's bus address fits within the
> > > + * client's DMA mask.
> > > + *
> > > + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot reach it.
> > >    */
> > >   static inline dma_addr_t
> > > -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t paddr)
> > > +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device *dev,
> > > +			phys_addr_t paddr, size_t size)
> > >   {
> > > -	return paddr + provider->bus_offset;
> > > +	dma_addr_t addr = paddr + provider->bus_offset;
> > > +
> > > +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> > > +					   dev->bus_dma_limit))
> 
> For PCI, bus_dma_limit almost always represents a constraint of how the host
> bridge is wired to the upstream system interconnect beyond; I don't believe
> PCI bridges are allowed to truncate addresses *within* a hierarchy so I
> wouldn't think it applies here.

I got the same impression from the spec: only the requester's DMA width
limitations matter. Bridge doesn't mangle addresses and transfers TLPs
as is.

Thanks

> 
> Thanks,
> Robin.
> 
> > > +		return DMA_MAPPING_ERROR;
> > > +
> > > +	return addr;
> > >   }
> > >   #endif /* _LINUX_PCI_P2P_H */
> 
