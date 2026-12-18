Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627980;
	b=PMNGctIE8xh4xEtgkOvYC39oQozC0492kygiux3HxR5Nf5YlOWux+SabTFyHqRMdd+0W
	 mHZIrW0JLgJov/WN13W0AFfuTGzMiEfXj2XAO+UzzhWxESrNcE54//urp14MXCU3Gtqza
	 E+9O419o0b5tMrN89kgqMEYpQGGGfot0ifDILgGVdP22Vr3i+Jr/I7GbRxTeqXb2a2LQR
	 h79qzW9a7iPdvIaZ6ewEWU3l2bviZfqdekn9DS+x0mo5WQTdiWawgQ+i3RT77XKsMukjz
	 ccD+hPgdl8CDZ98WrdlOUvxTOYmIq5tJq6DkP1dD+J/NFehv8YaTZdoMwBt7LY6JOlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627980;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=i7gfTvL+hJM/zhb/isejFvmyon8CQvFu8S0m3YRv5nA=;
	b=2YMXxWY8e8ksIpvHo2rPpZoWdbYvHShDlqpdqHYbQ47nTpQgSeJtJJobD3Tk5enoqMn8
	 UJqmlPMNg4++B0pUqNTnQvQdkUrOVwDPJ2lF+xlbreoS87mNDv0YzbHApZSviZpQfqSni
	 oHHwyaWAARb6CJEFdCAIuDRIooaCBxCnNQUhNehaAmO4pALTxRHSmE14W0Lbj1To/xQRA
	 KJz2wvVH3g+cv1r67c3lXBCpmEIMpLhuLFGg6Dq8EJQ9/yEZDdk+Z/JzIFw9WCFYVkmv/
	 rc0sIJfNZE1vlXV+4bre5j8SiWn3HGJ17glEq4EDSnUp1PP3UFohDK4pZsETrjPSlhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE6xLVXr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8F6606A32D;
	Fri, 18 Dec 2026 21:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE6xLVXr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25DDA1F000DA;
	Fri, 18 Dec 2026 21:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627980;
	bh=i7gfTvL+hJM/zhb/isejFvmyon8CQvFu8S0m3YRv5nA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QE6xLVXrweUyGg4L54O/ZDI2K4yTrrPmbISxebtVTRT292APCIlD+7rW7mdwO27rB
	 9mm+3Ff+F3VCekVyIj9ctkAUn/TZpP8drZ9gsCewhcwOCC8QT8988XZQbTznIhmNRu
	 5plUARUO5VQoDEaB2kOjH1yQbRZ/Ejzr+wE+EPvKio45l6yAQTFQfv95vIO59NRrrd
	 j/FlBAm0NTaJMvCHo4iVrZQNCeRqsnAXcvO2XLnBAoIOEKnI8BDfEtucomi2uHCADG
	 k2xZicFcOOP7PEpQluNJ6hbjxl6ImM2QqJamMsfaNqWWOlQty8ufzTgt5OCd6yVxQ6
	 2pKZUtw5t8rFA==
Date: Fri, 18 Dec 2026 23:06:16 +0200
From: Leon Romanovsky <leon@kernel.org>
To: "Summers, Stuart" <stuart.summers@intel.com>
Cc: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"Yang, Fei" <fei.yang@intel.com>,
	"Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"Roper, Matthew D" <matthew.d.roper@intel.com>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"Tauro, Riana" <riana.tauro@intel.com>,
	"Vijay, Anoop C" <anoop.c.vijay@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"Brost, Matthew" <matthew.brost@intel.com>,
	"Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261218210616.GK32164@unreal>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-8-stuart.summers@intel.com>
 <20261218070437.GF32164@unreal>
 <e48544e397b5cf891cc54b044e46d3cfea68a9b4.camel@intel.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e48544e397b5cf891cc54b044e46d3cfea68a9b4.camel@intel.com>

On Fri, Dec 18, 2026 at 06:31:25PM +0000, Summers, Stuart wrote:
> On Fri, 2026-12-18 at 09:04 +0200, Leon Romanovsky wrote:
> > On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
> > > PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address
> > > directly,
> > > with no IOVA allocation or dma_capable() check. A client with a DMA
> > > mask
> > > narrower than the provider's BAR bus address is handed an address
> > > it cannot
> > > reach, and silently truncates it.
> > > 
> > > Return DMA_MAPPING_ERROR if the client can't support the address
> > > width
> > > requested.
> > > 
> > > Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> > > ---
> > >  block/blk-mq-dma.c                | 16 +++++++++++-----
> > >  drivers/dma-buf/dma-buf-mapping.c |  9 +++++++--
> > >  drivers/iommu/dma-iommu.c         | 16 +++++++++++++---
> > >  include/linux/pci-p2pdma.h        | 19 +++++++++++++++++--
> > >  kernel/dma/direct.c               |  6 +++++-
> > >  mm/hmm.c                          |  6 +++++-
> > >  6 files changed, 58 insertions(+), 14 deletions(-)
> > 
> > <...>
> > 
> > > index 873de20a2247..942674d9c058 100644
> > > --- a/include/linux/pci-p2pdma.h
> > > +++ b/include/linux/pci-p2pdma.h
> > > @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state
> > > *state, struct device *dev,
> > >   * pci_p2pdma_bus_addr_map - Translate a physical address to a bus
> > > address
> > >   *                          for a PCI_P2PDMA_MAP_BUS_ADDR
> > > transfer.
> > >   * @provider:  P2P provider structure
> > > + * @dev:       client device performing the DMA
> > >   * @paddr:     physical address to map
> > > + * @size:      length of the range
> > >   *
> > >   * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
> > > + *
> > > + * Such a transfer bypasses IOVA allocation and DMA address
> > > translation, so
> > > + * nothing else ensures that the provider's bus address fits
> > > within the
> > > + * client's DMA mask.
> > > + *
> > > + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot
> > > reach it.
> > >   */
> > >  static inline dma_addr_t
> > > -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider,
> > > phys_addr_t paddr)
> > > +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct
> > > device *dev,
> > > +                       phys_addr_t paddr, size_t size)
> > >  {
> > > -       return paddr + provider->bus_offset;
> > > +       dma_addr_t addr = paddr + provider->bus_offset;
> > > +
> > > +       if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
> > > +                                          dev->bus_dma_limit))
> > > +               return DMA_MAPPING_ERROR;
> > 
> > Like everyone else, I agree with the idea. However, I have a feeling
> > that
> > this check is in the wrong place. It would be nicer to ensure that
> > the supplied
> > paddr is valid/reachable from the start.
> > 
> > This is especially problematic because pci_p2pdma_bus_addr_map() is
> > usually
> > called in a loop and may fail on the final iterations, leaving no
> > opportunity
> > to fall back to the CPU path.
> 
> Yeah I did originally have this in the caller layer, but the code is a
> little heavier (more subsystems impacted) and I was trying to keep this
> concise so we at least had a concensus on the problem statement here.
> 
> If you'd rather I expand that back to the caller, I can do that in the
> next rev.

Maybe we can refactor that part of the caller into a generic DMA helper.
Your device is the first to expose a limitation on P2P bus addresses, so
I hope we won't need to use this helper too often.

Thanks

> 
> Thanks,
> Stuart
> 
> > 
> > Thanks
> > 
> > > +
> > > +       return addr;
> > >  }
> > 
> > Thanks
> 
