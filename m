Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577482;
	b=AVk2G6fa71lWMjR/UH+V2Ywca8k3OI9q5l2qOIru6hs6FTOG9W+pxfAkyH1tA6a41ASc
	 U5sVWO0l+00xUHTxAoaBA+2Nas/4wl2yqj4d7awWrq4vg4xbtygIombvC/3eaLVDEyT3N
	 XxDRLGpa58UX/6sPxnLilihKnDUZuiPo3888LvH3VRDW5M1uuCk02Sy2dHKaibG7+3A+J
	 9h2lM93Ch8wUPBGoWiIdtSzN5tFlaT97mdmStGnMuJ3qUymA9cBzAcYkSf+P1oRdj7WEe
	 Oo5wmQesaGnoxT4bYf0N0PQh5clPYoxK/9u7SIAtRqIQt+sBnjAQd65M8O2pzJijl+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577482;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ScUU0f2WK2rW4BP1q/s33qZ2aEqruym23TOjFv222sE=;
	b=snUIpmbnyRKbwB8m215+kOeFDphVeLD+LPruVgIH8y3YoXMySFtZavk3dzjHKTJXWlQR
	 +K6VQkxscoa76JIUETDnGNwdkLzrGhquRUI/ZYpLI+2KAZhAyQRG8MksQr3z5ZSv6LUSt
	 /cZJkXms0aXeF0Dpu8b0/bpBwmAN/ppiE+g65VFRAG9rLifZA8aTZDBd+ac3Cvkh+0rpi
	 vKvM/25OKe6RVMFhI0jv8DwBdRodga7iQGhHmk27hHrV3pDtW+9fZP2KAembkcuuHqeD1
	 PAvqHuQeN1Ui7gsQvCi0Jhk9wbwpuNI2yO9YV1b2VgBV3Utc8ixb+laKydrRHxkc3Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMOZuwng;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D54606A338;
	Fri, 18 Dec 2026 07:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMOZuwng
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9A91F000D9;
	Fri, 18 Dec 2026 07:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577482;
	bh=ScUU0f2WK2rW4BP1q/s33qZ2aEqruym23TOjFv222sE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EMOZuwngfyUN+5VVaTc5XiVknnORcoSn3N77rGlg+RxmZ9TUd4+/BWa70a1SH0np6
	 2q0IXtQPmKsAqMypa4B1QNS9wM/gsSL1UKZHTlfKyMqIsjPh610QLQefKg6qilRmAa
	 19jkQYId3Zxup7j611JAUJHrYZBETy1bmcW4adv7jkuAoAXL4Ls8tVfdSqYdP9ryLE
	 ssbRLvOfZ9Qdz61638g/6nZ8uiVPXaTzw0ETMZHZDIMksXXNtmL0lv7jwrf6RwCLYq
	 TFkvRn2Qg+6W8f2qVwK9bfnssBRAQkw9/fHe/LFFK8tOwFB4wNrcvWaqUYVbiX0eTQ
	 NGvque94JG6bQ==
Date: Fri, 18 Dec 2026 09:04:37 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, linux-block@vger.kernel.org,
	linux-mm@kvack.org, thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com, alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com, anoop.c.vijay@intel.com, riana.tauro@intel.com,
	matthew.d.roper@intel.com, matthew.brost@intel.com
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261218070437.GF32164@unreal>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-8-stuart.summers@intel.com>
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

<...>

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

Like everyone else, I agree with the idea. However, I have a feeling that
this check is in the wrong place. It would be nicer to ensure that the supplied
paddr is valid/reachable from the start.

This is especially problematic because pci_p2pdma_bus_addr_map() is usually
called in a loop and may fail on the final iterations, leaving no opportunity
to fall back to the CPU path.

Thanks

> +
> +	return addr;
>  }

Thanks
