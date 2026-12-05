Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496710;
	b=D8a84YBe6U9pCvNkiEnzaFqAUxJGXc71fQxgVKzWEMMoBMpIyie7id1iofFAYRuQTFK8
	 Fik9asc0DHk6teWnZRZWqKxtB48FaefAQwdB0WU9T/ULJJNby14e+T5gXgtozsTlTgzA0
	 fPxv9dDpQRkeeK9IBUgD5er0cTdmwpyT+5NmfRCQaRRjl7ZUD5NxUroWOOx1li9NjfvL+
	 Rwg7WvBsIsImlaJm/TOBTEupHaafJ+/XQU/r9RuBmRgRE3h6gUwvik0JA+GyoQFupzyot
	 3l19PC0tHnvfOpxbmpQImK85F8IlESlIaEPstMRVxXTqbkIpzbkrISTFLcV61ppKXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=AvHvh0C/7R5nzRhAVbclbbRatzP0vI5WNpvw1QO/w5c=;
	b=hTkfdVukFidLg/BeCNwzCMOcNm//z8ZQMq0Km9fbwB1nxseq3qQpumhNhxuar8h2cRFG
	 HYbACE36nrSP7Dlt0WRroR5rNw8pg7Ytk7wVdSpYSbkI+6rw2St160aH/cN5FhKpmSCGU
	 L6XNmheoutqr/Yv7s1Kud7YpHH3b6YHwF17FZ2aqZLunx7NunpgpCJScX05c3h9QhaZ0/
	 3rLJ5uaQL1BqUtxxz/D2q49/CB+eE81xAMfLQOT8Sw2hMpNtV+ThDYor9DiLsFTdMbhC0
	 NKQ4XgaVi5h1dmzUPJHzeqHv8JvOHLAZamFqDo7DQqpLlWRVG9IIf75xv/jJkMhFN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZEIjRTCy;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4E3606A68F
	for <linux-block@vger.kernel.org>; Sat,  5 Dec 2026 18:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4E3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZEIjRTCy
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387504e1934so2155223eec.1
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 10:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796496708; x=1797101508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AvHvh0C/7R5nzRhAVbclbbRatzP0vI5WNpvw1QO/w5c=;
        b=ZEIjRTCypEX6OMpn/BHQCq8wgWZNf1szG2ftkqweVvcG1BZxrxG9tC5pc9tiGajrWQ
         8Amnb7cbYY9o9cXdLs20K+Qk5/Mx8JPbCQk4QFTwdlGHAahLRb/z7saMUvkWodcvrsMd
         UqUqiFRCEl4qqxOE31kRiZiAUCSPSOZELVE2bSGE20ra/MMyuIVgUKTppiq9tGNhRm4k
         2WBLQ0OvtzeVOZQuNTsmGJTOJ02Z6e0zbZNLWVxxHnhNKKqwPDvzFQnm5qDViIL4uA0d
         EBGkotCW/FtSVdWqrA3x6MryvPaxM+tZK4HsC63anjN29R68yvAt3U3xmRGkJWiRSrnM
         A3uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496708; x=1797101508;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AvHvh0C/7R5nzRhAVbclbbRatzP0vI5WNpvw1QO/w5c=;
        b=l3uqbNFoCt/BNoMahxK3hLs6ZUwttkUxB7efBKKWsOhwAOjdc9cKHLQ7g0cZFJuPHX
         NIyYU045XHjlPKhLskxLci5+26mZo123wBxqZ13iaqR9Uia3RNHRpfiaxPDVa77J95pX
         5QQ5EW0pqNh2e99Lt8z0zix9oQGUbU0sJTuru8w9FN8cs2pg/Olpvu06iGEJ2eGCDEFd
         xuD9w6lqnityzamQEqAKuFjLfL/lvXiKHSbdWr5cElfe+kf0OIn3pYD6bQI4nwomtYWa
         V16cvvDBx4DVKEelz/1iG7ceRKieVuvff7C/dqj47CqppvJ2vZo31yv56RQIqunBNjpH
         6OUw==
X-Gm-Message-State: AB4q+uEnbojV3WDXgY7IF9tZ0IUoleJEUL2/DU300e3QcONfKuRAhezW
	hJJSSexoxCHkNiyVcNDZOaacePZMFL6EpUVDSRpr9d70SIFmKegHMkCXOxy/g9HhTkC+jujJd6L
	MFCLLTsk=
X-Gm-Gg: AZFdTZep2QLXVXiEvFeYOXP40SIMldz4knjI+RQNKQTizMkcwHxD3Nmt5Oq0Lrf4eM8
	skcKj8i8dw4s+PPmOpEle2d2yoEIDbRFVDvB8I26A7IiQeakWu7YIl7TxfttZkTTOOVjeE5//lm
	8Y5GFnHQ/Fcf4dFcdQBT07uBmK0SOddlKtJWEWyeR9kJpaUwqrKZCYOE6AbJEJlkyO8ZnFsfROJ
	pyHiglYr20qgcjAwyPquzvz5TYnF+DJV3DDj1mYgBo4kiJggnZG6TtUMBwNHetEu3GuJ+vY7lKp
	dQe9tCnluNK1QHrqBscReFFMEL9iX6/TL6hHNh7XAl/aaqeCLTnEqfzhyn0DNkoAhkFdpx3Q8u6
	vfnNPUjHUPzA3PNK+zJ5SxYig3d2BdjOD/Q5O4tRT9smOdlIc4IzfTTtV26JNyaWJWypSFlLNcv
	WK4SnbDusiIxUwv+amGGheXOpDuPANikSMibDUxeiDqStuabAh8Ghpqufr3arEAFne38TQTpaAv
	Z0+c89gsk0a6M1/UDdrzQ9Q44fgypjhGDi2/LlFlVQPzVGSqu5NBwI0JWxx8WRRCAtjwmSTmnbn
	/0ESLEBnjPZMUT6ejw6As+G2e/4Z+XSfu9mSIvZcC3efXZ3dJ/byaBzu/20bv4zgK2WWGom30pA
	v9PNhbmmPd4+q5HArLWiKewIyNqdb7HIZB+I2KfO9KMPnCTc=
X-Received: by 2002:a05:7301:d196:b0:387:4b14:5d43 with SMTP id 5a478bee46e88-3875212bf11mr5304638eec.10.1796496707767;
        Sat, 05 Dec 2026 10:51:47 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm23373998eec.25.2026.12.05.10.51.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 10:51:47 -0800 (PST)
Message-ID: <8b442a4b-48b2-4c61-ba46-1517fc7dfd1c@kernel.dk>
Date: Sat, 5 Dec 2026 11:51:46 -0700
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
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [GIT PULL] block fixes for 7.4-rc6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Linus,

block fixes for this week. A bit bigger than I would've liked, and
honestly some of the NVMe changes _could_ have waited for 7.5. But they
are well tested and Keith already bundled them up, and here we are...
Expect only little bits going forward to close out the 7.4 kernel.
Anyway, this pull request contains:

- NVMe fixes via Keith:
  - nvme-fc fixes for a use-after-free in LS disconnect matching,
    uninitialized I/O queues on reconnect, and the result on transport
    failure
  - nvme-tcp fixes for a released socket in poll, the R2T length check
    overflow, and PDU alignment and header digest on the target side
  - nvme-multipath fixes for the ANATT timer teardown and
    delayed_removal_secs handling
  - Handle a missed doorbell write on a passthrough request
  - Limit Write Zeroes to 65536 logical blocks
  - Validate the dmabuf size and sg_table bounds in the dma-buf IO
    mapping
  - Bound the fabrics module parameters to avoid overflows
  - Wait for MMIO to come back after resume from suspend
  - Various nvmet fixes for configfs string overflows, zone append,
    reservation reports, CRTO, and the passthrough LBA format count
  - Quirks for Micron 2100 and UMIS AM6B0

- Error injection delay fixes: fail a delayed bio if its disk went
  away, and don't carry BIO_ERROR_INJECTED across a device change or
  drop it on a split.

Please pull!


The following changes since commit 348d25516523c3edfec477d56abde2b2491dbf9d:

  block: bounce user PI when writes may remap reference tags (2026-11-27 20:15:27 -0700)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261205

for you to fetch changes up to 09dada7837ffd45e1622a56dad1b01c609a91d01:

  block: copy BIO_ERROR_INJECTED to the split in bio_split() (2026-12-05 07:21:22 -0700)

----------------------------------------------------------------
block-7.4-20261205

----------------------------------------------------------------
Andrew Stellman (3):
      nvme-auth: validate DH value length when reusing a group
      nvme-fc: initialize result on transport failure
      nvme-hwmon: clamp threshold input before Kelvin conversion

Ankit Gupta (1):
      nvme: limit Write Zeroes to 65536 logical blocks

Artem Novak (1):
      nvme-pci: add missing newline to pci-dmabuf.h

Bean Huo (1):
      nvme-pci: add NVME_QUIRK_APST_BUF_512 for Micron 2100AI/AT

Bilal Hashim (1):
      nvme-pci: validate dmabuf size and sg_table bounds in nvme_dma_buf_io_map()

Bin Luo (1):
      nvmet-fc: put queue ref after FCP IOD cleanup

Guixin Liu (11):
      nvmet-fc: skip hostport handling when the LLDD provides no hosthandle
      nvme-fc: fix use-after-free in nvme_fc_match_disconn_ls()
      nvme-multipath: delete the ANATT timer after draining ana_work
      nvmet: zero the reservation report tail beyond NUMD
      nvmet: bound zone append to BIO_MAX_VECS segments
      nvme: guard nvme_strlen() against all-space strings
      nvme: trace the Set Features Save bit from the right position
      nvmet-fc: clear the DMA address of the fod that failed mapping
      nvme-fcloop: initialize port structures before publishing them
      nvme: mask the status before checking for Host Identifier Inconsistent
      nvmet: read CRTO from the capability register

Hou Tao (1):
      nvme-pci: handle the missed doorbell write due to passthrough req

Jens Axboe (1):
      Merge tag 'nvme-7.4-2026-12-03' of git://git.infradead.org/nvme into block-7.4

Lin Tzu Yang (2):
      nvmet: fix one-byte overflow in configfs string show callbacks
      nvmet: use scnprintf() in the passthru device_path show

Luke Macken (1):
      nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS AM6B0

Martin George (4):
      nvme-sysfs: serialize DH-HMAC-CHAP secret updates
      nvme-fabrics: bound reconnect_delay to avoid overflow
      nvme-fabrics: bound keep_alive_tmo to avoid overflow
      nvme-fabrics: bound fast_io_fail_tmo to avoid overflow

Md Haris Iqbal (3):
      block: fail a delayed bio if its disk was removed
      block: clear BIO_ERROR_INJECTED when a bio changes device
      block: copy BIO_ERROR_INJECTED to the split in bio_split()

Moritz Hiller (1):
      nvme-pci: wait for MMIO to come back after resume from suspend

Qiliang Yuan (3):
      nvme-multipath: keep a large delayed_removal_secs from wrapping around
      nvme-multipath: apply delayed_removal_secs changes to a pending removal
      nvme-multipath: don't wait for a grace period in nvme_mpath_set_live()

Seiji Nishikawa (1):
      nvme-tcp: fix use of a released socket in nvme_tcp_poll()

Shao Mingyin (4):
      nvme-fc: initialize I/O queues added during reconnect
      nvmet: fix the CSTS state iteration in debugfs
      nvmet: validate the LBA format count of a passthrough namespace
      nvme: bound the reservation report retry loop

Weiming Shi (1):
      nvmet-tcp: reserve connect header digest and align PDUs

Yehyeong Lee (1):
      nvme: reject a controller type change on reinitialization

Zhenwen Liang (1):
      nvme-tcp: avoid overflow in the R2T length check

 Documentation/block/error-injection.rst |  6 +--
 block/bio.c                             |  2 +
 block/error-injection.c                 | 10 ++++-
 drivers/nvme/host/auth.c                | 13 ++++++
 drivers/nvme/host/core.c                | 46 ++++++++++++++++++---
 drivers/nvme/host/fabrics.c             | 10 +++--
 drivers/nvme/host/fc.c                  | 28 +++++++------
 drivers/nvme/host/hwmon.c               |  2 +
 drivers/nvme/host/multipath.c           | 40 +++++++++++++++++--
 drivers/nvme/host/nvme.h                | 10 ++++-
 drivers/nvme/host/pci-dmabuf.c          | 16 +++++++-
 drivers/nvme/host/pci-dmabuf.h          |  2 +-
 drivers/nvme/host/pci.c                 | 53 ++++++++++++++++++++++---
 drivers/nvme/host/pr.c                  |  6 ++-
 drivers/nvme/host/sysfs.c               | 38 +++++++++++++-----
 drivers/nvme/host/tcp.c                 | 24 ++++++++---
 drivers/nvme/host/trace.c               |  2 +-
 drivers/nvme/target/configfs.c          | 13 +++---
 drivers/nvme/target/debugfs.c           |  9 +++--
 drivers/nvme/target/fabrics-cmd.c       |  2 +-
 drivers/nvme/target/fc.c                | 23 ++++++-----
 drivers/nvme/target/fcloop.c            | 28 ++++++++-----
 drivers/nvme/target/passthru.c          |  5 +++
 drivers/nvme/target/pr.c                |  3 ++
 drivers/nvme/target/tcp.c               | 15 ++++---
 drivers/nvme/target/zns.c               | 13 +++++-
 include/linux/bio.h                     |  4 +-
 27 files changed, 332 insertions(+), 91 deletions(-)

-- 
Jens Axboe

