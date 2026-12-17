Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532823;
	b=mYeP9RDJ4ic7PqhTHCmjoMVhWkVD39+Blojm5huez7lTKoLWJx2aspInmmAkM7oenC00
	 AHwqEsdj5jp1w2GrPNR9VYGC+YqHPpiz6tygN+FmxsQIRkWywBLzVzBY5vkJ94SyUxiCk
	 obOYMoAdnRUr9JqzHLIHHXufmHBBhlGcgvi8IdeCBnSDl6wygGCZSyoxW+/ft0OHxIPZj
	 OGY8DvCzKwYvL/WT6lRWhKQD1FG+jaDMH7wmkpIgTCVAwMb8yFRcJqT4OaNJpNhXdNu8A
	 jQpa7NWW9gpJR8twBq7Vw7kjNLIevsypM4yFrd7Y3e67KibwjTTnwHVSKfCMVNweKGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532823;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h+OerIDjiJ0YXIJX/nlxAwEojUFY/TBBNmQWR+sfTBs=;
	b=3DQPYjjrb5P+97ME03IN0p5KxYQBFYlU8iXquaGjg7Fpv0D+FkF5okYy+/zPLT3wHs9B
	 +K1snZQKW/Ffk3PJUKW8m7oRrFem4+mwn0h4iU23BLLwV2wh9jJ3hF8cC3iPQfCm9AZYf
	 OGU2IwF+0vIhjGw9sn5fV33FvlxDgrhHGLyj4I1zFP3zk8+dJhnsAsUQ78+BcB8ePV4+B
	 DQjqUhYT8GTvl0zqrYtbRL90ZThjAgn9j9CScLdWGx3soVjxs3DVqVydhSQjcM7pIQ8IY
	 DOUt8Igl1siT8GewY8Z2NxTSrAD5GgfTtoZ7Mc6w5mzPP4u0TXGOwVTh1M8DTmeE+tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEJv1O4+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CEE606A31D;
	Thu, 17 Dec 2026 18:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEJv1O4+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753A81F000D9;
	Thu, 17 Dec 2026 18:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532822;
	bh=h+OerIDjiJ0YXIJX/nlxAwEojUFY/TBBNmQWR+sfTBs=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=nEJv1O4+mUhCgy0So6VTWISnmwDGK/al7wASfIZRH8al/qvj3bho9F2v91PDZU2QN
	 3IOlZmT/nSw98nMoKtmOT+46eFK6ky5nb9zpnvUlljuEQ+vBNUma/+0NGOeYIHsBby
	 rAC1qtEbSHxhISwr7Soa/J34Pj9GHAbNKd1wGpRy08XM743Ot4jcEVKre7HxKFI6JA
	 oZCrwb3HeKcquovyNEMiS19XA+QmJoa9MJotyNM6QjuOUiO2X64FhYuWXODkfSjCKk
	 I/M1EZZpY1pocmCHJd0pRiZre37+IelZr2tzBFuzRUy9AP+FqoJYWg+vLnTKxDAltD
	 IK93CXbdty5Ng==
Date: Thu, 17 Dec 2026 12:40:21 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-block@vger.kernel.org,
	linux-mm@kvack.org, thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com,
	matthew.d.roper@intel.com, matthew.brost@intel.com,
	Leon Romanovsky <leonro@nvidia.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Lukas Wunner <lukas@wunner.de>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261217184021.GA2764435@bhelgaas>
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
In-Reply-To: <20261216215837.89235-8-stuart.summers@intel.com>

[+cc other P2PDMA and DMA mapping folks]

On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> with no IOVA allocation or dma_capable() check. A client with a DMA mask
> narrower than the provider's BAR bus address is handed an address it cannot
> reach, and silently truncates it.
> 
> Return DMA_MAPPING_ERROR if the client can't support the address width
> requested.
> 
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> ---
>  block/blk-mq-dma.c                | 16 +++++++++++-----
>  drivers/dma-buf/dma-buf-mapping.c |  9 +++++++--
>  drivers/iommu/dma-iommu.c         | 16 +++++++++++++---
>  include/linux/pci-p2pdma.h        | 19 +++++++++++++++++--
>  kernel/dma/direct.c               |  6 +++++-
>  mm/hmm.c                          |  6 +++++-
>  6 files changed, 58 insertions(+), 14 deletions(-)
> 
> diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
> index b89f4e6a17c3..c732560ee186 100644
> --- a/block/blk-mq-dma.c
> +++ b/block/blk-mq-dma.c
> @@ -77,9 +77,15 @@ static inline bool blk_can_dma_map_iova(struct request *req,
>  	return !(req_phys_gap_mask(req) & dma_get_merge_boundary(dma_dev));
>  }
>  
> -static bool blk_dma_map_bus(struct blk_dma_iter *iter, struct phys_vec *vec)
> +static bool blk_dma_map_bus(struct device *dma_dev, struct blk_dma_iter *iter,
> +			    struct phys_vec *vec)
>  {
> -	iter->addr = pci_p2pdma_bus_addr_map(iter->p2pdma.mem, vec->paddr);
> +	iter->addr = pci_p2pdma_bus_addr_map(iter->p2pdma.mem, dma_dev,
> +					     vec->paddr, vec->len);
> +	if (iter->addr == DMA_MAPPING_ERROR) {
> +		iter->status = BLK_STS_INVAL;
> +		return false;
> +	}
>  	iter->len = vec->len;
>  	return true;
>  }
> @@ -183,7 +189,7 @@ static bool blk_dma_map_iter_start(struct request *req, struct device *dma_dev,
>  	case PCI_P2PDMA_MAP_BUS_ADDR:
>  		/* don't leave the state of an earlier mapping to the caller */
>  		memset(state, 0, sizeof(*state));
> -		return blk_dma_map_bus(iter, &vec);
> +		return blk_dma_map_bus(dma_dev, iter, &vec);
>  	case PCI_P2PDMA_MAP_THRU_HOST_BRIDGE:
>  		/*
>  		 * P2P transfers through the host bridge are treated the
> @@ -260,7 +266,7 @@ bool blk_rq_dma_map_iter_next(struct request *req, struct device *dma_dev,
>  		return false;
>  
>  	if (iter->p2pdma.map == PCI_P2PDMA_MAP_BUS_ADDR)
> -		return blk_dma_map_bus(iter, &vec);
> +		return blk_dma_map_bus(dma_dev, iter, &vec);
>  	return blk_dma_map_direct(req, dma_dev, iter, &vec);
>  }
>  EXPORT_SYMBOL_GPL(blk_rq_dma_map_iter_next);
> @@ -385,7 +391,7 @@ bool blk_rq_integrity_dma_map_iter_next(struct request *req,
>  		return false;
>  
>  	if (iter->p2pdma.map == PCI_P2PDMA_MAP_BUS_ADDR)
> -		return blk_dma_map_bus(iter, &vec);
> +		return blk_dma_map_bus(dma_dev, iter, &vec);
>  	return blk_dma_map_direct(req, dma_dev, iter, &vec);
>  }
>  EXPORT_SYMBOL_GPL(blk_rq_integrity_dma_map_iter_next);
> diff --git a/drivers/dma-buf/dma-buf-mapping.c b/drivers/dma-buf/dma-buf-mapping.c
> index 5167cda7ea21..5f7aca8a648e 100644
> --- a/drivers/dma-buf/dma-buf-mapping.c
> +++ b/drivers/dma-buf/dma-buf-mapping.c
> @@ -152,8 +152,13 @@ struct sg_table *dma_buf_phys_vec_to_sgt(struct dma_buf_attachment *attach,
>  
>  	for (i = 0; i < nr_ranges; i++) {
>  		if (!dma->state) {
> -			addr = pci_p2pdma_bus_addr_map(provider,
> -						       phys_vec[i].paddr);
> +			addr = pci_p2pdma_bus_addr_map(provider, attach->dev,
> +						       phys_vec[i].paddr,
> +						       phys_vec[i].len);
> +			if (addr == DMA_MAPPING_ERROR) {
> +				ret = -EREMOTEIO;
> +				goto err_unmap_dma;
> +			}
>  		} else if (dma_use_iova(dma->state)) {
>  			ret = dma_iova_link(attach->dev, dma->state,
>  					    phys_vec[i].paddr, mapped_len,
> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
> index 78742aeba932..aef0020173c5 100644
> --- a/drivers/iommu/dma-iommu.c
> +++ b/drivers/iommu/dma-iommu.c
> @@ -1458,17 +1458,27 @@ int iommu_dma_map_sg(struct device *dev, struct scatterlist *sg, int nents,
>  			break;
>  		case PCI_P2PDMA_MAP_NONE:
>  			break;
> -		case PCI_P2PDMA_MAP_BUS_ADDR:
> +		case PCI_P2PDMA_MAP_BUS_ADDR: {
> +			dma_addr_t bus_addr;
> +
> +			bus_addr = pci_p2pdma_bus_addr_map(p2pdma_state.mem,
> +							   dev, sg_phys(s),
> +							   s->length);
> +			if (bus_addr == DMA_MAPPING_ERROR) {
> +				ret = -EREMOTEIO;
> +				goto out_restore_sg;
> +			}
> +
>  			/*
>  			 * iommu_map_sg() will skip this segment as it is marked
>  			 * as a bus address, __finalise_sg() will copy the dma
>  			 * address into the output segment.
>  			 */
> -			s->dma_address = pci_p2pdma_bus_addr_map(
> -				p2pdma_state.mem, sg_phys(s));
> +			s->dma_address = bus_addr;
>  			sg_dma_len(s) = s->length;
>  			sg_dma_mark_bus_address(s);
>  			continue;
> +		}
>  		default:
>  			ret = -EREMOTEIO;
>  			goto out_restore_sg;
> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
> index 873de20a2247..942674d9c058 100644
> --- a/include/linux/pci-p2pdma.h
> +++ b/include/linux/pci-p2pdma.h
> @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state, struct device *dev,
>   * pci_p2pdma_bus_addr_map - Translate a physical address to a bus address
>   *			     for a PCI_P2PDMA_MAP_BUS_ADDR transfer.
>   * @provider:	P2P provider structure
> + * @dev:	client device performing the DMA
>   * @paddr:	physical address to map
> + * @size:	length of the range
>   *
>   * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
> + *
> + * Such a transfer bypasses IOVA allocation and DMA address translation, so
> + * nothing else ensures that the provider's bus address fits within the
> + * client's DMA mask.
> + *
> + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot reach it.
>   */
>  static inline dma_addr_t
> -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t paddr)
> +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device *dev,
> +			phys_addr_t paddr, size_t size)
>  {
> -	return paddr + provider->bus_offset;
> +	dma_addr_t addr = paddr + provider->bus_offset;
> +
> +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> +					   dev->bus_dma_limit))
> +		return DMA_MAPPING_ERROR;
> +
> +	return addr;
>  }
>  
>  #endif /* _LINUX_PCI_P2P_H */
> diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
> index 25e9a86835fd..7442d6fc8726 100644
> --- a/kernel/dma/direct.c
> +++ b/kernel/dma/direct.c
> @@ -616,7 +616,11 @@ int dma_direct_map_sg(struct device *dev, struct scatterlist *sgl, int nents,
>  			break;
>  		case PCI_P2PDMA_MAP_BUS_ADDR:
>  			sg->dma_address = pci_p2pdma_bus_addr_map(
> -				p2pdma_state.mem, sg_phys(sg));
> +				p2pdma_state.mem, dev, sg_phys(sg), sg->length);
> +			if (sg->dma_address == DMA_MAPPING_ERROR) {
> +				ret = -EREMOTEIO;
> +				goto out_unmap;
> +			}
>  			sg_dma_mark_bus_address(sg);
>  			break;
>  		default:
> diff --git a/mm/hmm.c b/mm/hmm.c
> index 2b307992f86c..dfb991bd4fe6 100644
> --- a/mm/hmm.c
> +++ b/mm/hmm.c
> @@ -961,8 +961,12 @@ dma_addr_t hmm_dma_map_pfn(struct device *dev, struct hmm_dma_map *map,
>  		pfns[idx] |= HMM_PFN_P2PDMA;
>  		break;
>  	case PCI_P2PDMA_MAP_BUS_ADDR:
> +		dma_addr = pci_p2pdma_bus_addr_map(p2pdma_state->mem, dev,
> +						   paddr, map->dma_entry_size);
> +		if (dma_addr == DMA_MAPPING_ERROR)
> +			return DMA_MAPPING_ERROR;
>  		pfns[idx] |= HMM_PFN_P2PDMA_BUS | HMM_PFN_DMA_MAPPED;
> -		return pci_p2pdma_bus_addr_map(p2pdma_state->mem, paddr);
> +		return dma_addr;
>  	default:
>  		return DMA_MAPPING_ERROR;
>  	}
> -- 
> 2.43.0
> 
