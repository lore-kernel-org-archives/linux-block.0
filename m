Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.190.85.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010255;
	b=0Tudf7nGGgrgMuMlFGOXAUKqFkGnMUlPsCPK9aGEP1Wpdp4HyA5XQcvii5cCWmlQuu0h
	 BCtql0T+hrgzC1Sw/Krw7TQVDGVYGXZsWgfxkTOnSUsPlTOluPOtkbJAN5cBFgWuIWOwv
	 NLZ09lQnbGI5jPPL71nWQuAocSAZfsa8YisFrm7OidrpwfGMeRrORkSydg0xUuiUqVtcO
	 vw5Rj89kxaWQwjnqVknHtoQ7KCt2/On7+931AXbsrR4ckckYdG1ZtqFKW/QnNKTK9Z8Ft
	 fHgHREQ8RBbok5XpeTqEvqQhAKxWooglHrCVP1DdbxeXRRe8F2LlmRdYVYxmup6b8yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=mdZ06n7t3QGz1aemD/zCi26cbvwKs2D03zC77ta+Iys=;
	b=z9f9sawgNYFHY83ZvDNcMXn/heReckTni2gUb00EF8blap57nAFc0Y9KY0Lp72uBhGzM
	 PyoI1QolR3AKvJBis0g5+YoUjsalD4alyCqaoHOcQ6+NbBCoZvHrHbwFD0iGe7qhBe9lQ
	 C18HlN/BEMaYf23s3Zfe0+DExvb6RmLUvJQ8avjqb0FQN2rFZkdIsPlQu9Zvq7AZabShg
	 RqGYHi9DMLidgqq3Rr6pGJ18QQohOuph+TSxScMLBplnfBCtKs0Kn+dumq4LoUlnKKfPn
	 hPx8TEi08B64Zpgf3p7E4Mi2THUBfq8te43Ff4vqfkLl00l9F3bltqsoyMnAxPlqv+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gribouille.eu;
	spf=pass smtp.mailfrom=gribouille.eu;
	dkim=pass header.d=gribouille.eu header.i=@gribouille.eu header.a=rsa-sha256 header.s=default header.b=1vr9YhcO;
	arc=none smtp.remote-ip=109.190.85.91
Received: from pmg.gribouille.eu (pmg.gribouille.eu [109.190.85.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43ED4606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 17:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43ED4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=gribouille.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gribouille.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=gribouille.eu header.i=@gribouille.eu header.a=rsa-sha256 header.s=default header.b=1vr9YhcO
Received: from pmg.gribouille.eu (localhost [127.0.0.1])
	by pmg.gribouille.eu (Proxmox) with ESMTP id EDBCDECFA;
	Fri, 11 Dec 2026 17:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gribouille.eu;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:from:from:message-id:mime-version:reply-to:subject:subject
	:to:to; s=default; bh=mdZ06n7t3QGz1aemD/zCi26cbvwKs2D03zC77ta+Iy
	s=; b=1vr9YhcOFdmW9THOmAYkx1RW6+sXZTVchoA35DhBdx8QfYKoHUDI66aHnH
	hV0mGX+pNQkfnjlzWwc2XxySly5WudsGdzV09MmwNO/SWeniKBSe6JRrndZVuo1S
	IZ7GDSZ2elLXD7b+PfXNBXuDfY+ljX0d1BOPRPgN00DYmmBUI=
Received: from web.192.168.1.210 (unknown [192.168.1.120])
	by pmg.gribouille.eu (Proxmox) with ESMTP;
	Fri, 11 Dec 2026 17:30:45 +0000 (UTC)
From: Julien <nospam.kernel@gribouille.eu>
To: linux-nvme@lists.infradead.org
Cc: linux-block@vger.kernel.org, Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>
Subject: [BUG] nvme-pci: invalid CQEs (genctr mismatch) and ext4 corruption, then panic in blk_mq_complete_request_remote (WD SN7100, 7.4-rc4)
Date: Fri, 11 Dec 2026 18:30:44 +0100
Message-ID: <179700979056.283835.5358367543506082107@gribouille.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

I am not competent in this area, so this report was drafted with the best
LLMs I could find. Hopefully this won't offend anyone.

A laptop running a v7.4-rc4 based Debian kernel logged a burst of invalid
NVMe completions on two I/O queues, then ext4 metadata errors on the same
drive, and panicked about 4 seconds later in the NVMe completion
interrupt. This has happened once and I cannot reproduce it on demand.
It has not been tested on a vanilla kernel or on v7.4-rc5/rc6.

Kernel:   Debian 7.4~rc4-1~exp1 (v7.4-rc4 based), PREEMPT(lazy)
          Taint W only, from an unrelated amdgpu DC warning
          (dc_dmub_srv.c:1755) about 28 hours earlier.
          Command line includes amd_iommu=off. I/O scheduler: none.
Machine:  HP ZBook Ultra G1a 14, AMD Ryzen AI Max+ PRO 395,
          BIOS X89 01.04.03
Drive:    WD_BLACK SN7100 4TB [15b7:5045] (rev 01), DRAM-less,
          fw 7613H0WD
          "allocated 32 MiB host memory buffer (8 segments)"
          "platform quirk: setting simple suspend"
          "32/0/0 default/read/poll queues"
          PCIe Gen4 x4, ASPM L1 with L1.2 enabled, MSI-X
Uptime:   ~2.7 days; one s2idle cycle about 38 hours before the panic.

Sequence (all from the efi_pstore record below; no NVMe timeout, abort
or controller reset was logged in that boot):

1. 231713.970: eight "genctr mismatch" / "invalid id" pairs on queue 11
   (tags 0x2d9-0x2e0, all "expected 0x0", some tags reported twice
   with different genctr values within microseconds), then at
   231714.045 two more on queue 6 (tag 0x30e). These messages are
   ratelimited, so further invalid completions in the following
   seconds may not have been logged.
2. 231714.498: ext4 on nvme0n1p4 reads garbage group descriptors
   ("Invalid inode bitmap blk <random 64-bit value>" for block groups
   17920-17929).
3. 231718.321: WARN_ON_ONCE in req_ref_put_and_test() (block/blk.h:725)
   called from flush_end_io(): the flush request's reference count was
   already zero, i.e. a completion arrived for a flush request that was
   not in flight.
4. In the same nvme_poll_cq() pass, blk_mq_complete_request_remote()
   dereferences a NULL rq->mq_hctx (CR2 0xfe), i.e. another completion
   resolved to a freed request. The register values suggest command IDs
   0x9346 and 0xa356 for these two completions, but this is not decoded.
5. Kernel panic - not syncing: Fatal exception in interrupt.

My reading is that the drive (or something on the completion path)
posted completions for command IDs that were not outstanding, the 4-bit
genctr check rejected most of them, and the two that happened to match
an idle request caused the WARN and the oops. The patch "nvme: reject
completions for requests that are not in flight" (Chao Shi, linux-nvme,
22 May 2026), found with an emulated device, appears to cover the
panic part; I could not find a later revision or a merge.

After the reboot:
- The ext4 superblock of nvme0n1p4 is "clean with errors": 13 seconds
  after mount, ext4_mb_generate_buddy reported block bitmap / group
  descriptor mismatches in groups 23895, 24572, 26532 and 27326. A full
  e2fsck has not been run yet.
- nvme smart-log: critical_warning 0, media_errors 0, percentage_used 0%,
  num_err_log_entries 6 (the 16 error-log entries read back empty),
  unsafe_shutdowns 29, power_on_hours 575.
- lspci of the drive: DevSta CorrErr+ UnsupReq+, CESta AdvNonFatalErr+.

The kernel has no debuginfo, so the trace is not decoded. I can provide
more information, test patches or enable extra debugging if that helps.

The log below was recovered from efi_pstore after a manual power cycle;
nothing else was logged after the previous unrelated messages at
229260:

[231713.969704] nvme nvme0: request 0x2d9 genctr mismatch (got 0x6 expected 0x0)
[231713.969726] nvme nvme0: invalid id 25305 completed on queue 11
[231713.969730] nvme nvme0: request 0x2d9 genctr mismatch (got 0x2 expected 0x0)
[231713.969732] nvme nvme0: invalid id 8921 completed on queue 11
[231713.969734] nvme nvme0: request 0x2da genctr mismatch (got 0xa expected 0x0)
[231713.969735] nvme nvme0: invalid id 41690 completed on queue 11
[231713.969737] nvme nvme0: request 0x2db genctr mismatch (got 0x3 expected 0x0)
[231713.969738] nvme nvme0: invalid id 13019 completed on queue 11
[231713.969739] nvme nvme0: request 0x2db genctr mismatch (got 0x5 expected 0x0)
[231713.969740] nvme nvme0: invalid id 21211 completed on queue 11
[231713.969741] nvme nvme0: request 0x2df genctr mismatch (got 0xc expected 0x0)
[231713.969742] nvme nvme0: invalid id 49887 completed on queue 11
[231713.969743] nvme nvme0: request 0x2e0 genctr mismatch (got 0x8 expected 0x0)
[231713.969744] nvme nvme0: invalid id 33504 completed on queue 11
[231713.969744] nvme nvme0: request 0x2dc genctr mismatch (got 0x7 expected 0x0)
[231713.969746] nvme nvme0: invalid id 29404 completed on queue 11
[231714.045287] nvme nvme0: request 0x30e genctr mismatch (got 0xa expected 0xe)
[231714.045304] nvme nvme0: invalid id 41742 completed on queue 6
[231714.045307] nvme nvme0: request 0x30e genctr mismatch (got 0xb expected 0xe)
[231714.045309] nvme nvme0: invalid id 45838 completed on queue 6
[231714.498243] EXT4-fs error (device nvme0n1p4): ext4_read_inode_bitmap:140: comm ThreadPoolForeg: Invalid inode bitmap blk 3427832699479390787 in block_group 17920
[231714.498295] EXT4-fs error (device nvme0n1p4): ext4_read_inode_bitmap:140: comm ThreadPoolForeg: Invalid inode bitmap blk 6362888179358032105 in block_group 17921
[231714.498299] EXT4-fs error (device nvme0n1p4): ext4_read_inode_bitmap:140: comm ThreadPoolForeg: Invalid inode bitmap blk 14268720754767794710 in block_group 17922
[231714.498303] EXT4-fs error (device nvme0n1p4): ext4_read_inode_bitmap:140: comm ThreadPoolForeg: Invalid inode bitmap blk 9483837007031641155 in block_group 17923
[231714.498306] EXT4-fs error (device nvme0n1p4): ext4_read_inode_bitmap:140: comm ThreadPoolForeg: Invalid inode bitmap blk 2360930538905695494 in block_group 17924
[231714.498309] EXT4-fs error (device nvme0n1p4): ext4_read_inode_bitmap:140: comm ThreadPoolForeg: Invalid inode bitmap blk 10553983215480807095 in block_group 17925
[231714.498312] EXT4-fs error (device nvme0n1p4): ext4_read_inode_bitmap:140: comm ThreadPoolForeg: Invalid inode bitmap blk 14428169474133314593 in block_group 17926
[231714.498315] EXT4-fs error (device nvme0n1p4): ext4_read_inode_bitmap:140: comm ThreadPoolForeg: Invalid inode bitmap blk 11792412454970798103 in block_group 17927
[231714.498317] EXT4-fs error (device nvme0n1p4): ext4_read_inode_bitmap:140: comm ThreadPoolForeg: Invalid inode bitmap blk 6281124194888181647 in block_group 17928
[231714.498320] EXT4-fs error (device nvme0n1p4): ext4_read_inode_bitmap:140: comm ThreadPoolForeg: Invalid inode bitmap blk 8466057053000373941 in block_group 17929
[231718.320961] ------------[ cut here ]------------
[231718.320976] WARNING: block/blk.h:725 at flush_end_io+0x31e/0x370, CPU#1: swapper/1/0
[231718.321003] Modules linked in: usblp sg cdc_mbim cdc_wdm cdc_ncm cdc_ether usbnet r8152 uas usb_storage mii snd_usb_audio snd_usbmidi_lib usbhid snd_rawmidi tcp_diag inet_diag nft_fib_ipv6 nft_ct nft_fib_ipv4 nft_fib wireguard libcurve25519 libchacha20poly1305 libchacha libpoly1305 ip6_udp_tunnel udp_tunnel dummy sd_mod scsi_mod scsi_common uinput snd_seq_dummy snd_hrtimer nf_conntrack_netlink xt_nat xt_tcpudp hid_sensor_prox hid_sensor_gyro_3d hid_sensor_trigger hid_sensor_iio_common kfifo_buf industrialio rfcomm hid_sensor_hub snd_seq snd_seq_device xt_conntrack xt_MASQUERADE bridge stp llc xt_set ip_set nft_chain_nat nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 xt_addrtype nft_compat x_tables nf_tables xfrm_user xfrm_algo overlay algif_hash algif_skcipher af_alg qrtr bnep dm_mod binfmt_misc nls_ascii nls_cp437 vfat fat intel_rapl_msr snd_acp_legacy_mach intel_rapl_common snd_acp_mach snd_soc_nau8821 snd_acp3x_rn snd_acp70 snd_acp_i2s snd_acp_pdm snd_acp_pcm
[231718.321003]  snd_soc_dmic snd_sof_amd_rembrandt snd_sof_amd_acp
[231718.321125]  snd_sof_pci snd_sof_xtensa_dsp mt7925e snd_sof mt7925_common mt792x_lib snd_sof_utils snd_pci_ps edac_mce_amd mt76_connac_lib snd_soc_acpi_amd_match snd_ctl_led snd_amd_sdw_acpi soundwire_amd mt76 snd_hda_codec_alc269 btusb soundwire_generic_allocation btmtk snd_hda_codec_realtek_lib kvm_amd soundwire_bus snd_hda_scodec_cs35l56_spi btrtl hp_bioscfg snd_hda_codec_atihdmi snd_hda_scodec_component regmap_spi btbcm mac80211 snd_hda_codec_generic snd_hda_codec_hdmi snd_soc_sdca btintel snd_hda_intel kvm firmware_attributes_class bluetooth snd_soc_core snd_hda_codec amd_isp4_capture snd_compress cfg80211 snd_pcm_dmaengine videobuf2_vmalloc snd_hda_core irqbypass videobuf2_memops snd_acp_pci videobuf2_v4l2 aesni_intel snd_amd_acpi_mach snd_intel_dspcfg hp_wmi ecdh_generic snd_hda_scodec_cs35l56_i2c gf128mul snd_intel_sdw_acpi snd_acp_legacy_common sparse_keymap wmi_bmof snd_hda_scodec_cs35l56 videodev rapl snd_hwdep snd_pci_acp6x amdxdna snd_hda_cirrus_scodec
[231718.321125]  pcspkr snd_pcm snd_soc_cs35l56_shared
[231718.321214]  snd_soc_cs_amp_lib snd_pci_acp5x spd5118 videobuf2_common cs_dsp snd_timer snd_rn_pci_acp3x drm_shmem_helper snd_acp_config rfkill snd mc snd_soc_acpi libarc4 soundcore joydev serial_multi_instantiate snd_pci_acp3x amd_pmc k10temp ac evdev amd_pmf amdtee parport_pc ccp lp ppdev parport tee i2c_dev msr nvme_fabrics efi_pstore efivarfs autofs4 ext4 mbcache jbd2 crc32c_cryptoapi amdgpu drm_buddy amdxcp drm_panel_backlight_quirks gpu_sched drm_ttm_helper ttm drm_exec i2c_algo_bit drm_suballoc_helper drm_display_helper hid_multitouch hid_generic cec i2c_hid_acpi rc_core i2c_hid xhci_pci drm_client_lib drm_panel xhci_hcd sp5100_tco drm_kms_helper nvme watchdog usbcore thunderbolt nvme_core amd_sfh i2c_piix4 video nvme_keyring drm hid serio_raw configfs gpio_keys usb_common i2c_smbus crc16 nvme_auth battery button wmi soc_button_array
[231718.321325] CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G        W           7.4-amd64 #1 PREEMPT(lazy)  Debian 7.4~rc4-1~exp1 
[231718.321335] Tainted: [W]=WARN
[231718.321337] Hardware name: HP HP ZBook Ultra G1a 14 inch Mobile Workstation PC/8D01, BIOS X89 Ver. 01.04.03 12/03/2025
[231718.321343] RIP: 0010:flush_end_io+0x31e/0x370
[231718.321349] Code: a9 00 01 00 ff 75 2a 48 8b 41 20 48 85 c0 74 44 49 8b 57 10 48 2b 43 68 48 8b 52 40 48 8b 52 20 65 48 01 42 18 e9 0a fe ff ff <0f> 0b e9 33 fd ff ff e8 46 f8 9f ff eb d8 f0 83 a8 58 01 00 00 01
[231718.321353] RSP: 0018:ffffcd10c05bce60 EFLAGS: 00010046
[231718.321358] RAX: 000000000000007f RBX: ffff8c55430a3600 RCX: 0000000000000086
[231718.321360] RDX: 0000000000000001 RSI: 0000000000000000 RDI: ffff8c55415f0a80
[231718.321362] RBP: ffff8c55415f0a80 R08: 0000cee8bf0b4e88 R09: 00000000068cec7e
[231718.321364] R10: ffff8c55430a3600 R11: ffff8c554a78a400 R12: 0000000000000000
[231718.321365] R13: ffff8c5603065b68 R14: 0000000000009346 R15: ffff8c6a03f98600
[231718.321368] FS:  0000000000000000(0000) GS:ffff8c73a8df7000(0000) knlGS:0000000000000000
[231718.321370] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[231718.321372] CR2: 00007fee2fcde288 CR3: 000000137562c000 CR4: 0000000000f50ef0
[231718.321375] PKRU: 55555554
[231718.321377] Call Trace:
[231718.321385]  <IRQ>
[231718.321395]  __blk_mq_end_request+0x146/0x210
[231718.321406]  ? blk_mq_end_request+0x20/0x40
[231718.321416]  nvme_poll_cq+0x1bb/0x360 [nvme]
[231718.321428]  nvme_irq+0x59/0x90 [nvme]
[231718.321437]  __handle_irq_event_percpu+0x69/0x210
[231718.321450]  handle_irq_event+0x38/0x90
[231718.321455]  handle_edge_irq+0xc8/0x190
[231718.321462]  __common_interrupt+0x50/0x160
[231718.321473]  ? tick_irq_enter+0x74/0x90
[231718.321481]  common_interrupt+0x80/0xa0
[231718.321493]  </IRQ>
[231718.321493]  <TASK>
[231718.321494]  asm_common_interrupt+0x26/0x40
[231718.321501] RIP: 0010:cpuidle_enter_state+0xcd/0x650
[231718.321504] Code: 00 00 e8 36 0b 11 ff e8 61 ee ff ff 49 89 c4 0f 1f 44 00 00 31 ff e8 72 57 0d ff 45 84 ff 0f 85 76 01 00 00 fb 0f 1f 44 00 00 <45> 85 f6 0f 88 ed 01 00 00 44 89 f5 41 83 fe 09 0f 87 8e 04 00 00
[231718.321505] RSP: 0018:ffffcd10c017be58 EFLAGS: 00000246
[231718.321506] RAX: ffff8c73a8df7000 RBX: ffff8c5580894000 RCX: 0000000000000000
[231718.321507] RDX: 0000d2bf2034d7b5 RSI: 0000000000000000 RDI: 0000000000000000
[231718.321507] RBP: 0000000000000003 R08: fffffff666eca61f R09: 0000000000000000
[231718.321508] R10: 0000d2c8ba43973d R11: 0000000000000000 R12: 0000d2bf2034d7b5
[231718.321509] R13: ffffffff982777a0 R14: 0000000000000003 R15: 0000000000000000
[231718.321511]  ? cpuidle_enter_state+0xbe/0x650
[231718.321513]  cpuidle_enter+0x31/0x50
[231718.321524]  do_idle+0x1e6/0x310
[231718.321530]  cpu_startup_entry+0x29/0x30
[231718.321532]  start_secondary+0x126/0x180
[231718.321540]  common_startup_64+0x13e/0x151
[231718.321547]  </TASK>
[231718.321548] ---[ end trace 0000000000000000 ]---
[231718.321586] BUG: kernel NULL pointer dereference, address: 00000000000000fe
[231718.321592] #PF: supervisor read access in kernel mode
[231718.321595] #PF: error_code(0x0000) - not-present page
[231718.321596] PGD 0 P4D 0 
[231718.321599] Oops: Oops: 0000 [#1] SMP NOPTI
[231718.321602] CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Tainted: G        W           7.4-amd64 #1 PREEMPT(lazy)  Debian 7.4~rc4-1~exp1 
[231718.321605] Tainted: [W]=WARN
[231718.321605] Hardware name: HP HP ZBook Ultra G1a 14 inch Mobile Workstation PC/8D01, BIOS X89 Ver. 01.04.03 12/03/2025
[231718.321607] RIP: 0010:blk_mq_complete_request_remote+0x17/0x50
[231718.321610] Code: 00 00 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 f3 0f 1e fa 0f 1f 44 00 00 c7 87 98 00 00 00 02 00 00 00 48 8b 47 10 <66> 83 b8 fe 00 00 00 01 74 12 f6 47 1a 40 74 07 31 c0 c3 cc cc cc
[231718.321611] RSP: 0018:ffffcd10c05bced0 EFLAGS: 00010057
[231718.321612] RAX: 0000000000000000 RBX: ffff8c5541189800 RCX: ffff8c554a5a9218
[231718.321614] RDX: 0000000000000000 RSI: ffff8c554a5a9000 RDI: ffff8c56c085ac00
[231718.321615] RBP: ffff8c56033388b0 R08: 0000cee8bf0b4e88 R09: 0000000000000356
[231718.321616] R10: ffff8c55430a3600 R11: ffff8c554a78a400 R12: ffff8c56c085ac00
[231718.321616] R13: ffffcd10c05bcf10 R14: 000000000000a356 R15: ffff8c6a03f98600
[231718.321617] FS:  0000000000000000(0000) GS:ffff8c73a8df7000(0000) knlGS:0000000000000000
[231718.321619] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[231718.321620] CR2: 00000000000000fe CR3: 000000137562c000 CR4: 0000000000f50ef0
[231718.321621] PKRU: 55555554
[231718.321621] Call Trace:
[231718.321622]  <IRQ>
[231718.321623]  nvme_poll_cq+0x148/0x360 [nvme]
[231718.321625]  nvme_irq+0x59/0x90 [nvme]
[231718.321628]  __handle_irq_event_percpu+0x69/0x210
[231718.321630]  handle_irq_event+0x38/0x90
[231718.321632]  handle_edge_irq+0xc8/0x190
[231718.321634]  __common_interrupt+0x50/0x160
[231718.321636]  ? tick_irq_enter+0x74/0x90
[231718.321637]  common_interrupt+0x80/0xa0
[231718.321639]  </IRQ>
[231718.321640]  <TASK>
[231718.321640]  asm_common_interrupt+0x26/0x40
[231718.321642] RIP: 0010:cpuidle_enter_state+0xcd/0x650
[231718.321643] Code: 00 00 e8 36 0b 11 ff e8 61 ee ff ff 49 89 c4 0f 1f 44 00 00 31 ff e8 72 57 0d ff 45 84 ff 0f 85 76 01 00 00 fb 0f 1f 44 00 00 <45> 85 f6 0f 88 ed 01 00 00 44 89 f5 41 83 fe 09 0f 87 8e 04 00 00
[231718.321644] RSP: 0018:ffffcd10c017be58 EFLAGS: 00000246
[231718.321645] RAX: ffff8c73a8df7000 RBX: ffff8c5580894000 RCX: 0000000000000000
[231718.321646] RDX: 0000d2bf2034d7b5 RSI: 0000000000000000 RDI: 0000000000000000
[231718.321647] RBP: 0000000000000003 R08: fffffff666eca61f R09: 0000000000000000
[231718.321647] R10: 0000d2c8ba43973d R11: 0000000000000000 R12: 0000d2bf2034d7b5
[231718.321648] R13: ffffffff982777a0 R14: 0000000000000003 R15: 0000000000000000
[231718.321650]  ? cpuidle_enter_state+0xbe/0x650
[231718.321652]  cpuidle_enter+0x31/0x50
[231718.321654]  do_idle+0x1e6/0x310
[231718.321655]  cpu_startup_entry+0x29/0x30
[231718.321657]  start_secondary+0x126/0x180
[231718.321659]  common_startup_64+0x13e/0x151
[231718.321661]  </TASK>
[231718.321662] Modules linked in: usblp sg cdc_mbim cdc_wdm cdc_ncm cdc_ether usbnet r8152 uas usb_storage mii snd_usb_audio snd_usbmidi_lib usbhid snd_rawmidi tcp_diag inet_diag nft_fib_ipv6 nft_ct nft_fib_ipv4 nft_fib wireguard libcurve25519 libchacha20poly1305 libchacha libpoly1305 ip6_udp_tunnel udp_tunnel dummy sd_mod scsi_mod scsi_common uinput snd_seq_dummy snd_hrtimer nf_conntrack_netlink xt_nat xt_tcpudp hid_sensor_prox hid_sensor_gyro_3d hid_sensor_trigger hid_sensor_iio_common kfifo_buf industrialio rfcomm hid_sensor_hub snd_seq snd_seq_device xt_conntrack xt_MASQUERADE bridge stp llc xt_set ip_set nft_chain_nat nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 xt_addrtype nft_compat x_tables nf_tables xfrm_user xfrm_algo overlay algif_hash algif_skcipher af_alg qrtr bnep dm_mod binfmt_misc nls_ascii nls_cp437 vfat fat intel_rapl_msr snd_acp_legacy_mach intel_rapl_common snd_acp_mach snd_soc_nau8821 snd_acp3x_rn snd_acp70 snd_acp_i2s snd_acp_pdm snd_acp_pcm
[231718.321662]  snd_soc_dmic snd_sof_amd_rembrandt snd_sof_amd_acp
[231718.321686]  snd_sof_pci snd_sof_xtensa_dsp mt7925e snd_sof mt7925_common mt792x_lib snd_sof_utils snd_pci_ps edac_mce_amd mt76_connac_lib snd_soc_acpi_amd_match snd_ctl_led snd_amd_sdw_acpi soundwire_amd mt76 snd_hda_codec_alc269 btusb soundwire_generic_allocation btmtk snd_hda_codec_realtek_lib kvm_amd soundwire_bus snd_hda_scodec_cs35l56_spi btrtl hp_bioscfg snd_hda_codec_atihdmi snd_hda_scodec_component regmap_spi btbcm mac80211 snd_hda_codec_generic snd_hda_codec_hdmi snd_soc_sdca btintel snd_hda_intel kvm firmware_attributes_class bluetooth snd_soc_core snd_hda_codec amd_isp4_capture snd_compress cfg80211 snd_pcm_dmaengine videobuf2_vmalloc snd_hda_core irqbypass videobuf2_memops snd_acp_pci videobuf2_v4l2 aesni_intel snd_amd_acpi_mach snd_intel_dspcfg hp_wmi ecdh_generic snd_hda_scodec_cs35l56_i2c gf128mul snd_intel_sdw_acpi snd_acp_legacy_common sparse_keymap wmi_bmof snd_hda_scodec_cs35l56 videodev rapl snd_hwdep snd_pci_acp6x amdxdna snd_hda_cirrus_scodec
[231718.321686]  pcspkr snd_pcm snd_soc_cs35l56_shared
[231718.321704]  snd_soc_cs_amp_lib snd_pci_acp5x spd5118 videobuf2_common cs_dsp snd_timer snd_rn_pci_acp3x drm_shmem_helper snd_acp_config rfkill snd mc snd_soc_acpi libarc4 soundcore joydev serial_multi_instantiate snd_pci_acp3x amd_pmc k10temp ac evdev amd_pmf amdtee parport_pc ccp lp ppdev parport tee i2c_dev msr nvme_fabrics efi_pstore efivarfs autofs4 ext4 mbcache jbd2 crc32c_cryptoapi amdgpu drm_buddy amdxcp drm_panel_backlight_quirks gpu_sched drm_ttm_helper ttm drm_exec i2c_algo_bit drm_suballoc_helper drm_display_helper hid_multitouch hid_generic cec i2c_hid_acpi rc_core i2c_hid xhci_pci drm_client_lib drm_panel xhci_hcd sp5100_tco drm_kms_helper nvme watchdog usbcore thunderbolt nvme_core amd_sfh i2c_piix4 video nvme_keyring drm hid serio_raw configfs gpio_keys usb_common i2c_smbus crc16 nvme_auth battery button wmi soc_button_array
[231718.321730] CR2: 00000000000000fe
[231718.321734] ---[ end trace 0000000000000000 ]---
[231718.717120] RIP: 0010:blk_mq_complete_request_remote+0x17/0x50
[231718.717162] Code: 00 00 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 f3 0f 1e fa 0f 1f 44 00 00 c7 87 98 00 00 00 02 00 00 00 48 8b 47 10 <66> 83 b8 fe 00 00 00 01 74 12 f6 47 1a 40 74 07 31 c0 c3 cc cc cc
[231718.717166] RSP: 0018:ffffcd10c05bced0 EFLAGS: 00010057
[231718.717172] RAX: 0000000000000000 RBX: ffff8c5541189800 RCX: ffff8c554a5a9218
[231718.717175] RDX: 0000000000000000 RSI: ffff8c554a5a9000 RDI: ffff8c56c085ac00
[231718.717176] RBP: ffff8c56033388b0 R08: 0000cee8bf0b4e88 R09: 0000000000000356
[231718.717177] R10: ffff8c55430a3600 R11: ffff8c554a78a400 R12: ffff8c56c085ac00
[231718.717179] R13: ffffcd10c05bcf10 R14: 000000000000a356 R15: ffff8c6a03f98600
[231718.717180] FS:  0000000000000000(0000) GS:ffff8c73a8df7000(0000) knlGS:0000000000000000
[231718.717181] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[231718.717182] CR2: 00000000000000fe CR3: 000000137562c000 CR4: 0000000000f50ef0
[231718.717184] PKRU: 55555554
[231718.717187] Kernel panic - not syncing: Fatal exception in interrupt
[231718.717720] Kernel Offset: 0x14e00000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)

Thanks,
Julien

This report was drafted by Claude Opus 5.5 and reviewed by Gemini 4 Neon (xhigh) and Claude Fable 5.2 (medium).

