Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796195460;
	b=zTt5mPisdoZ6ihlMQhX2WqHt8ZaWhLSLk8PqKJJMQQLVVCRtKcj6f3Ant+zf2zffRd/o
	 tLOPc9wd1Ly99A8wPVp+GRh7dLeYXGchO1J3s/XYxDZIH0kV8Ffp0fvMf38YdqS2owNkz
	 6OkWrAAMnPds4cPJ8NkHAWnf5QSfe+Y6112PsbwzJ1Oj4RFu9dqhCnfKvgXidtt/lQecj
	 bT8OVTC1ECw5ocxr7MoF9aOZCL7AYcTplK3W3K2aTYq+oTpdbOYeCOkr+jrFe3qhNQRJ+
	 oKFav7OfPJqlmog+8d9sA3ZW7FxuyP9ErAWBMiJAW/XUirWq19sAdll7Hjt+Z3tzpnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
	b=vuHZNWMVNGn31HrhriwHG2IAbzcWCBel2meutQ1QX9b4roWp8pVha9ViAWYryvbhpzt5
	 eGqZlsi3WmvqZf8xhkF6YHFNtDaa65inM6GM1TJk8O9UKEIV9HVopzDXA1IF9IHOIWfAi
	 /rhdvTaSWEYb1IMhxZPN7kvDX9L7lbUDorvLAWYIFjgJDimaeZIDcLhdfM4XaTtVFW0gZ
	 Y+8flr0Q1KLqj+GLaHW6fLez2hmiSUXetJ2NoidaAnCMyGQFHnTuPgSWzKhlQ5Yp+P26F
	 zuKiDoPedsOeKhT+5799SKD/EmxVOoLZiHDgJLE1hMFZbKG8wPO+PGCgSNeN7twBWDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kakd8SO6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5D8606A31A
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 07:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF5D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kakd8SO6
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-70b875f6f13so9793700eaf.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 23:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796195459; cv=none;
        d=google.com; s=arc-20260327;
        b=CkcxD3WSO4zgfWBUt4SKdMPq/lJ99ytfnLsFSHE47BprgFdNYTEHdsQMj3HYpbscfi
         lyotNDObF13kfNmBBxbaTpC4Ymi6iwkIputN3CCCy4CXoKmMa/7fqIDtXyb37o1uguy0
         3i2dVo6GIGmOXPq7Y/Et/q1JXMP5bX3yk7C6GRkRVh00tCQ85RBcEFYh0WFFAlrXrLVb
         Ny3YuWl0YhKayYemj10n2hJKVJP+xEaER72kMqWpjgXOuCJ8KMZUEE+ZWicOlF7iB5Px
         cSSdJLCmdF+hQ0n0Y1nh0o6hApdR7UmrnBv22U5Lu5T2d0QHiwPR2rP+L0fmGaSlUB7f
         QA+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
        fh=lbk0gdFTAigdUPXP+pGKvEeyt6f5CBRWsfrFoZZ3tbs=;
        b=JqFwDIpmBOs6eka0yq5Glu7ji2vUwtvtAE1aYvIcZ9WYh5b8tq+XxY4wNwwYCtduF+
         xGd8S4zU7dwCDi4NwWPUhwpY5GRojvfpQ62ZeVnXHMXAa+WNm5m2dstNjfCEsqVsCWzR
         kBCccQpsI9z9eyMYyoXVS9j3z42v48irBTr4IvyAD+EBjwBNOIXITdnNfXU6zbvOm+LU
         b2CAFeQpkQ9UXPKAKbllLuWy/c9P6uIiXtfZ6PQJOpG+ljWP/ozVAeKoJ2zj81wa4ofU
         4VKULOa3B7jejWGpJHrrjvrPdtAU+H0v2v8IcYaHFJKaIbWlBPi4fclVIHZlLGd5sgG2
         vjTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195459; x=1796800259; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
        b=Kakd8SO6bw0kNLhG8o/U730orvi6ltPHUDk3m4QXi/f+BKD1NRCsGk1Nh23yyewNoq
         Q56+g+OWZk3LUXdXFu5HdFkATYC9r+Lum7dCtZYa47s4upnAQO9qyX4RzdO4gP2XXUhv
         Tj5HLgI83aT81PnbeyN6q8HmDad0s9pZ4P3I9HMkvHRiFIPjwqcUewFPsqWOaz6KuNV0
         4dgfhKVXOENXOeeivNsowmTxJQa1kxIcW+gRfKSEo78XfZ3re4dk/7CiEV33mmU5UksS
         N1SOxT7gZpj/WbHv9AQB7aWjXbhmlq0dEWMccPi/mqM/YaJTRSaMPabPUfLeC2YzUExi
         cosQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195459; x=1796800259;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
        b=CMwikMA+g9a0zeuaxf6zuljRQAyZTh2X1y+gLF6TUwGno4B/Fiph+g1dIpbvl1Zz0M
         kKwxN3FH/eKM9i6UrMy5fBvwRbPpbkogBBrL/FHjrmLBFUKkFyJuU7qJOrNGNTue13Lp
         t8q2j8O53pzel6ptSUDjRLXG+HOrg0okA+MxqokCsDeVAprIEvbAdFayCPMjjQkgKjhG
         U5Dx1RaSMZjM/zSrfLE28jwDMD23MG0Dh6nt8BBR0o1llKhmKP9Mj2Zt//wnE+d7w/s0
         Te1v5BRGUR9fzqlkE4b4ZvJ+m7iWzIMeQ/qQapd3kTwXoUoYRznYryyMK/+dhXs04duG
         JG/Q==
X-Forwarded-Encrypted: i=1; AL+hErF+A6dP2Rfj4vGzPqKv9FDYhoGQOdm+oNw3ED5DKJ7XOe0QmcRObxoYng3ZR9WNCinuCskreveP4rAt8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/KXnH5xP9c7QbvxN61OzyXSy6OhL0ZN6aJSeAQ/OuCSDug/S6H
	UPmdQfDMhPJdFEKX1VUhQ5sfQ/52h+v5kUVuLmOXjBq5hX/FRQ7MPjGkNUBXQ8WQHVKUfIVhyih
	oUJeVtZRjDtIFArmUQnK7McKC+0tqWr4UsAzJ
X-Gm-Gg: AZFdTZcW2ii/eoK4Z+GQBUPm5q44KW8+NaF60zT51x/nsTNiURwdCHnfhHWAujdTPUW
	hxmBCaclftsjgGNjvFrAKlsh8dcns8SoOUANzvekXbugnCdGOAoZBgN6EUS5Yyy5Axg+DtGQs2b
	d6vlvn+5f1LGAUi4xvEdZi4WMHJmxQKbE7aeYJ8y5bbEeY+QeBHJA8Ql1Nkc+MAFN5qwxUVSPEJ
	04s0BuQK27I+fEJfW9MP34p0WCd3g8lvfaUldBGn7lL1M4GyRXAKlSIycUIo4HTGc+2sUPTogKt
	8JtfG1jZG/nN/a2DIrh1DHP13JN1+a9WPdtjuxKnckF+OzIFOfc1P7IzfBQjM90+Ai/7FYj+mJR
	GkiYWUtCaq/hJMnMD2nE4tKOwpNEEtxDXn4f56UOOFEqvkmjxTXiYvSBCMKuZ1ogcXx9dI8OMCB
	o0bcmJVU28Oitrn0bDMVNelmsw1vySCN0APwNvmmWTOnnS4T88aODB
X-Received: by 2002:a05:6820:2226:b0:71a:ff0f:27d3 with SMTP id
 006d021491bc7-71b395d5721mr37953231eaf.68.1796195458466; Tue, 01 Dec 2026
 23:10:58 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5byg5pmT5a6c?= <rabbitrogi@gmail.com>
Date: Wed, 2 Dec 2026 15:10:47 +0800
X-Gm-Features: Aa3M54qNRuMEcmewaclBS9IYyp8ox2Af4BZQFZhyFbpTaoq_s62Tt84mWLyElzI
Message-ID: <CALsN8W8-KKxMpr78_Qd9J5tXc+-dDZi7d4hM4rzwDmEJJbdurg@mail.gmail.com>
Subject: [BUG] dm-raid/raid1: IRQ stack overflow in bio completion during
 fstrim on NVMe
To: dm-devel@lists.linux.dev
Cc: linux-raid@vger.kernel.org, linux-block@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This is a plain-text resend. The earlier message was rejected by the
lists because it contained an HTML part.

Ubuntu Launchpad bug:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2179436

Running fstrim on an XFS filesystem located on an LVM RAID1 logical
volume backed by two NVMe SSDs can overflow the x86_64 IRQ stack and
panic the kernel.

I reproduced this on Ubuntu 6.17.0-14-generic and 7.0.0-44-generic
kernels. The kernels were not tainted. Ubuntu's default weekly
fstrim.timer was sufficient to trigger the original panics; no special
application workload was required.

Reducing the dm-raid device's discard_max_bytes avoids the panic in
repeated tests and appears to bound the problematic bio-completion
chain. This is a workaround, not a fix.

Only Ubuntu distribution kernels have been tested so far. I have not
yet reproduced this on an unmodified upstream/mainline kernel.

Affected versions
=================

- 6.17.0-14-generic (#14~24.04.1-Ubuntu)
- 7.0.0-44-generic (#44-Ubuntu), Ubuntu 26.04 LTS

Hardware and storage topology
=============================

- Dell PowerEdge R640
- Two Samsung MZPLJ12THALA NVMe SSDs
- No hardware RAID controller in this storage path

The filesystem stack is:

    XFS on /export
      -> LVM RAID1 logical volume (dm-raid, raid1)
        -> dm-linear rimage/rmeta mappings
          -> partitions on the two NVMe SSDs

The RAID1 members are in sync. No MCE/EDAC errors or NVMe media errors
were observed. The same failure occurred on multiple CPUs and across
several boots.

Reproduction
============

WARNING: These steps can panic the machine. Use them only on a test
system or during a maintenance window, with a working console and
crash-dump/recovery mechanism.

With the default dm-raid queue limit:

    discard_max_bytes = 2199023255040 bytes (approximately 2 TiB)

running:

    fstrim -v /export

was enough to trigger the panic in multiple independent tests. The
default weekly fstrim.timer also triggered it.

The failure is more reproducible with a value just below 4 GiB:

    echo 4294963200 > /sys/block/dm-X/queue/discard_max_bytes
    fstrim -v /export

Replace dm-X with the top-level dm-raid device. This setting caused
the panic within seconds in two separate tests.

Actual result
=============

The kernel reports an IRQ stack guard-page hit, followed by an oops and:

    Kernel panic - not syncing: Fatal exception in interrupt

The following is an abridged trace from 7.0.0-44-generic. Register
dumps, kernel addresses, and dozens of repeated callback groups have
been omitted.

    BUG: IRQ stack guard page was hit ...
    Oops: stack guard page: 0000 [#1] SMP PTI
    CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Not tainted 7.0.0-44-generic #44-Ubuntu
    Hardware name: Dell Inc. PowerEdge R640
    RIP: 0010:bdev_end_io_acct+0x6e/0x280
    Call Trace:
     <IRQ>
     dm_io_acct+0x70/0x160
     __dm_io_complete+0x1b3/0x330
     dm_io_dec_pending+0x3c/0xa0
     clone_endio+0x94/0x1d0
     bio_endio+0x15e/0x210
     __dm_io_complete+0x168/0x330
     dm_io_dec_pending+0x3c/0xa0
     clone_endio+0x94/0x1d0
     bio_endio+0x15e/0x210
     [the preceding callback group repeats dozens of times]
     md_end_clone_io+0x4f/0x140
     bio_endio+0x15e/0x210
     raid_end_bio_io+0x49/0x170 [raid1]
     r1_bio_write_done.part.0+0x3e/0x50 [raid1]
     raid1_end_write_request+0x122/0x3f0 [raid1]
     bio_endio+0x15e/0x210
     __dm_io_complete+0x168/0x330
     dm_io_dec_pending+0x3c/0xa0
     clone_endio+0x94/0x1d0
     bio_endio+0x15e/0x210
     blk_mq_end_request_batch+0x142/0x680
     nvme_pci_complete_batch+0x57/0x70 [nvme]
     nvme_irq+0x87/0xa0 [nvme]
     __handle_irq_event_percpu+0x59/0x230
     handle_irq_event+0x36/0x90
     handle_edge_irq+0xd3/0x1a0
     __common_interrupt+0x50/0x160
     common_interrupt+0x51/0xe0
     ...
    Kernel panic - not syncing: Fatal exception in interrupt

On 6.17.0-14-generic, the same IRQ stack guard-page failure occurred
with RIP in __slab_free and with __dm_io_complete, dm_io_dec_pending,
and clone_endio in the IRQ portion of the trace.

Expected result
===============

A legal discard size or queue limit must not overflow the IRQ stack.
Deep bio completion chains should be flattened, deferred, or otherwise
bounded rather than recursively consuming the interrupt stack.

discard_max_bytes experiments
=============================

Each "pass" below means one complete fstrim invocation over the same
XFS filesystem. A crash is probabilistic near the boundary, so a
single pass is not considered proof of safety.

- 16777216 bytes (16 MiB): 1 pass
- 134217728 bytes (128 MiB): 1 pass
- 536870912 bytes (512 MiB): 4 passes
- 1073741824 bytes (1 GiB): 6 passes
- 1342177280 bytes (1.25 GiB): 3 passes
- 1610612736 bytes (1.5 GiB): 3 passes
- 1879048192 bytes (1.75 GiB): 3 passes
- 2147483648 bytes (2 GiB): 1 pass and 1 panic
- 4294963200 bytes (4 GiB minus 4 KiB): 2 panics
- Default, approximately 2 TiB: multiple panics on both affected kernel series

At 16 MiB, bpftrace tracing of bio_split during one fstrim run counted
587762 discard-related splits, with most split sizes at the configured
16 MiB limit. During that test, upper-layer discard bios up to
approximately 4 GiB were still observed being split.

This suggests that the limit changes where bios are split and appears
to bound the problematic completion chain. It is not simply reducing
the duration of one hardware interrupt.

Workaround
==========

Setting the top-level dm-raid device's discard_max_bytes to 1 GiB has
survived six complete fstrim runs:

    echo 1073741824 > /sys/block/dm-X/queue/discard_max_bytes

I also installed a device-specific udev rule so the value is restored
after reboot or device reactivation. The weekly fstrim timer remains
enabled.

This is only an empirical workaround. In particular, 1.75 GiB passed
three tests while 2 GiB later crashed on a repeat test, so the exact
boundary is timing-dependent.

Additional observations
=======================

- Full kernel logs and vmcores were captured with pstore/ERST and kdump.
- The failure occurs in interrupt context while completing NVMe
requests, not in the fstrim process's own stack.
- The trace shows repeated synchronous parent/child bio completion
callbacks through DM core and md RAID1.
- No storage-media or machine-check errors were found.

Possibly related historical fix
================================

Commit c8156fc77d07 ("dm raid: fix updating of max_discard_sectors
limit", 2019) described nested clone_endio callbacks and stack
corruption for an older dm-raid queue-limit bug. I do not know whether
the current failure has the same root cause, but its failure mode is
similar enough to mention.

Data available for maintainers
==============================

Sanitized log excerpts are included above. Full raw logs and
compressed vmcores are retained locally. Because raw logs and
especially vmcores can contain site or application data, they are not
attached publicly; selected evidence can be shared privately with a
trusted maintainer if required.
