Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237772;
	b=Q8PEZlRfJS58gDIAdTpVAc3uOxihoCnMjcu7NxsZ1sPkYAzCZIkS+bPhyLBtjJjeDOND
	 Uqwbnv+d/YIwsuV4ufzji7PANhCn1mKqc/4L0ADDM9VUbwZoC3UGYR0APpm/YGCERT9jk
	 YhD1llVaFRTHMsVX2M1+yrWRQzSfXk63WD1fuVCq24UPvpySg5T4GhS/NOhNH+qiNzL4x
	 DWrIQlq74kpD+3fH4PuYwBJU1IPBMkO26hc2gg2SXTuDt5ziDflMUWpaxL+Kv3Vzox2TJ
	 6K0pMIohhiE9DBj6Oflg8iBHX7FwiMi8WoZ6iPveoHe7EX2XyoghT4KEabwnK+RxaDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237772;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=GbGfpPy24wK6BbBhHf6GYtG9jLp61eoT2esaW1nXn8s=;
	b=KmFc0ykoXZ1TI6qo1+PWkhjhCSrks8GvDpXk9e5MQRDEgwT0qKlccD1YW9RKrpwCuy9p
	 aeq14zKqmUPEtLyDNrvV2IJwftul7jjeNEBqNkgLBXVtyN1MVjuuNxkKIbvDm9oXYPHfJ
	 s6zZbZS2viq8xyWXhtCosE7LJvO1QMSJCVJX5Ff5bD/8iJ3OlvRurLADyIvH2HatXb/8d
	 RpzNMrQjQKiru83ceiXWte715Dya/btVYXScdhbGFB5+0VcFS+mCsHpahgyHcjkS/BFX5
	 QOA5VRy1qlfz/zSulVXDKKX4n1mwX4KDXlooKI5w5pNMcHZIQJUFm8wjSotV5EyWTDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sXPjGNmb;
	arc=none smtp.remote-ip=95.215.58.243
Received: from mta1.migadu.com (out-243.mta1.migadu.com [95.215.58.243])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2E4606A329
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 08:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2E4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sXPjGNmb
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7gYCxGtnVJukNVkCsvKaSR/vBdQmtit8oRBifn6EUqI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797237770; v=1; x=1797842570;
 b=sXPjGNmbj4MQIFlBa0HGL5p0yjzVpXO891+AS6/yTkJfW7BhBLFRDxyaKbVUWcW8GhJr9Wol
 YvdPy3IwgVZK1xCDUEkKaVQzWuRs7/N4L0/EES9EscsspAKcs2eqr2M1jnPzK9ZYmcF4g6pIcVV
 XZTZSdxlFf3r3ELeStUTK4Y4=
X-Envelope-To: linux-block@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 7cb5f55458b5b489;
	Mon, 14 Dec 2026 08:42:50 +0000
X-Mizu-Trace-ID: 7cb5f55458b5b489
X-Migadu-Flow: FLOW_OUT
Message-ID: <fb203299-8103-4b81-8703-9ea8a1287a54@linux.dev>
Date: Mon, 14 Dec 2026 08:42:49 +0000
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
To: "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
 linux-block@vger.kernel.org
From: John Garry <john.garry@linux.dev>
Subject: Hang in blkcg_init_disk()
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

JFYI, I noticed this hang for scsi_debug when trying to unbind and bind 
the sd driver:

# lsscsi
[0:0:0:0]    disk    Linux    scsi_debug       0191  /dev/sda
[3:0:0:0]    cd/dvd  QEMU     QEMU DVD-ROM     2.5+  /dev/sr0
[N:0:0:1]    disk    QEMU NVMe Ctrl__1                          /dev/nvme0n1
# echo "0:0:0:0" > /sys/bus/scsi/drivers/sd/unbind
[   13.918989] sd 0:0:0:0: [sda] Synchronizing SCSI cache
# echo "0:0:0:0" > /sys/bus/scsi/drivers/sd/bind
[   31.601383] INFO: task sh:307 blocked for more than 15 seconds.
[   31.601404]       Not tainted 7.3.0-dirty #1354
[   31.601408] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" 
disables this message.
[   31.601411] task:sh              state:D stack:26376 pid:307 
tgid:307   ppid:301    task_flags:0x400100 flags:0x00080000
[   31.601431] Call Trace:
[   31.601435]  <TASK>
[   31.601444]  __schedule+0x1179/0x44c0
[   31.601515]  ? __pfx___schedule+0x10/0x10
[   31.601524]  ? lock_release+0xc9/0x290
[   31.601534]  ? _raw_spin_unlock_irqrestore+0x2c/0x50
[   31.601545]  schedule+0xd2/0x260
[   31.601553]  blkcg_init_disk+0xfd/0x530
[   31.601567]  ? __pfx_blkcg_init_disk+0x10/0x10
[   31.601577]  ? __pfx_var_wake_function+0x10/0x10
[   31.601588]  ? do_raw_spin_unlock+0x40/0x250
[   31.601598]  __alloc_disk_node+0x29f/0x640
[   31.601608]  ? sd_probe+0x93/0xef0
[   31.601620]  blk_mq_alloc_disk_for_queue+0x30/0x60
[   31.601630]  sd_probe+0xd2/0xef0
[   31.601642]  really_probe+0x1ca/0x5c0
[   31.601654]  __driver_probe_device+0x19c/0x3b0
[   31.601665]  device_driver_attach+0x42/0xa0
[   31.601674]  bind_store+0xca/0x120
[   31.601685]  ? __pfx_sysfs_kf_write+0x10/0x10
[   31.601692]  kernfs_fop_write_iter+0x2fb/0x4a0
[   31.601705]  vfs_write+0x92d/0xfd0
[   31.601716]  ? expand_files+0x51a/0x850
[   31.601724]  ? __pfx_vfs_write+0x10/0x10
[   31.601733]  ? __lock_acquire+0x607/0x1f70
[   31.601747]  ? lock_acquire+0x185/0x2e0
[   31.601782]  ksys_write+0xf2/0x1d0
[   31.601792]  ? __pfx_ksys_write+0x10/0x10
[   31.601799]  ? lockdep_hardirqs_on_prepare+0xdc/0x190
[   31.601806]  ? trace_hardirqs_on+0x18/0x160
[   31.601815]  ? ktime_get_coarse_real_ts64+0x111/0x150
[   31.601823]  ? do_syscall_64+0x533/0x610

The issue is also in v7.4-rc6.

I checked v7.0, and that errors which -ENOMEM - maybe this has never worked.

Below is my x86 defconfig diff over vanilla - it does not seem to happen 
for vanilla.

I'll continue to check, but if anyone has any ideas (then let me know).

Thanks,
John

--- a/arch/x86/configs/x86_64_defconfig
+++ b/arch/x86/configs/x86_64_defconfig
@@ -4,7 +4,6 @@ CONFIG_POSIX_MQUEUE=y
  CONFIG_AUDIT=y
  CONFIG_NO_HZ=y
  CONFIG_HIGH_RES_TIMERS=y
-CONFIG_PREEMPT_VOLUNTARY=y
  CONFIG_BSD_PROCESS_ACCT=y
  CONFIG_TASKSTATS=y
  CONFIG_TASK_DELAY_ACCT=y
@@ -25,7 +24,6 @@ CONFIG_CGROUP_PERF=y
  CONFIG_CGROUP_MISC=y
  CONFIG_CGROUP_DEBUG=y
  CONFIG_BLK_DEV_INITRD=y
-CONFIG_KALLSYMS_ALL=y
  CONFIG_PROFILING=y
  CONFIG_KEXEC=y
  CONFIG_SMP=y
@@ -51,10 +49,10 @@ CONFIG_CPU_FREQ_GOV_ONDEMAND=y
  CONFIG_X86_ACPI_CPUFREQ=y
  CONFIG_IA32_EMULATION=y
  CONFIG_KPROBES=y
-CONFIG_JUMP_LABEL=y
  CONFIG_MODULES=y
  CONFIG_MODULE_UNLOAD=y
  CONFIG_MODULE_FORCE_UNLOAD=y
+CONFIG_BLK_DEV_ZONED=y
  CONFIG_BLK_CGROUP_IOLATENCY=y
  CONFIG_BLK_CGROUP_IOCOST=y
  CONFIG_BLK_CGROUP_IOPRIO=y
@@ -101,15 +99,8 @@ CONFIG_NETFILTER_XT_MATCH_CONNTRACK=y
  CONFIG_NETFILTER_XT_MATCH_POLICY=y
  CONFIG_NETFILTER_XT_MATCH_STATE=y
  CONFIG_IP_NF_IPTABLES=y
-CONFIG_IP_NF_FILTER=y
-CONFIG_IP_NF_TARGET_REJECT=y
-CONFIG_IP_NF_TARGET_MASQUERADE=m
-CONFIG_IP_NF_MANGLE=y
  CONFIG_IP6_NF_IPTABLES=y
  CONFIG_IP6_NF_MATCH_IPV6HEADER=y
-CONFIG_IP6_NF_FILTER=y
-CONFIG_IP6_NF_TARGET_REJECT=y
-CONFIG_IP6_NF_MANGLE=y
  CONFIG_NET_SCHED=y
  CONFIG_NET_CLS_CGROUP=y
  CONFIG_NET_EMATCH=y
@@ -132,12 +123,33 @@ CONFIG_DEBUG_DEVRES=y
  CONFIG_CONNECTOR=y
  CONFIG_BLK_DEV_LOOP=y
  CONFIG_VIRTIO_BLK=y
+CONFIG_BLK_DEV_NVME=y
+CONFIG_NVME_MULTIPATH=y
+CONFIG_NVME_VERBOSE_ERRORS=y
+CONFIG_NVME_HWMON=y
+CONFIG_NVME_FC=y
+CONFIG_NVME_TCP=y
+CONFIG_NVME_TCP_TLS=y
+CONFIG_NVME_HOST_AUTH=y
+CONFIG_NVME_TARGET=y
+CONFIG_NVME_TARGET_DEBUGFS=y
+CONFIG_NVME_TARGET_PASSTHRU=y
+CONFIG_NVME_TARGET_LOOP=y
+CONFIG_NVME_TARGET_FC=y
+CONFIG_NVME_TARGET_FCLOOP=y
+CONFIG_NVME_TARGET_TCP=y
+CONFIG_NVME_TARGET_TCP_TLS=y
+CONFIG_NVME_TARGET_AUTH=y
  CONFIG_BLK_DEV_SD=y
  CONFIG_BLK_DEV_SR=y
  CONFIG_CHR_DEV_SG=y
  CONFIG_SCSI_CONSTANTS=y
  CONFIG_SCSI_SPI_ATTRS=y
+CONFIG_ISCSI_TCP=y
+CONFIG_SCSI_DEBUG=y
  CONFIG_SCSI_VIRTIO=y
+CONFIG_SCSI_DH=y
+CONFIG_SCSI_DH_ALUA=y
  CONFIG_ATA=y
  CONFIG_SATA_AHCI=y
  CONFIG_ATA_PIIX=y
@@ -147,8 +159,21 @@ CONFIG_PATA_SCH=y
  CONFIG_MD=y
  CONFIG_BLK_DEV_MD=y
  CONFIG_BLK_DEV_DM=y
+CONFIG_DM_CRYPT=y
  CONFIG_DM_MIRROR=y
  CONFIG_DM_ZERO=y
+CONFIG_DM_MULTIPATH=y
+CONFIG_DM_MULTIPATH_QL=y
+CONFIG_DM_MULTIPATH_ST=y
+CONFIG_DM_MULTIPATH_HST=y
+CONFIG_DM_MULTIPATH_IOA=y
+CONFIG_DM_UEVENT=y
+CONFIG_TARGET_CORE=y
+CONFIG_TCM_IBLOCK=y
+CONFIG_TCM_FILEIO=y
+CONFIG_TCM_PSCSI=y
+CONFIG_LOOPBACK_TARGET=y
+CONFIG_ISCSI_TARGET=y
  CONFIG_MACINTOSH_DRIVERS=y
  CONFIG_MAC_EMUMOUSEBTN=y
  CONFIG_NETDEVICES=y
@@ -173,10 +198,10 @@ CONFIG_SERIAL_8250=y
  CONFIG_SERIAL_8250_CONSOLE=y
  CONFIG_SERIAL_8250_NR_UARTS=32
  CONFIG_SERIAL_8250_EXTENDED=y
-CONFIG_SERIAL_8250_MANY_PORTS=y
  CONFIG_SERIAL_8250_SHARE_IRQ=y
  CONFIG_SERIAL_8250_DETECT_IRQ=y
  CONFIG_SERIAL_8250_RSA=y
+CONFIG_SERIAL_8250_MANY_PORTS=y
  CONFIG_SERIAL_NONSTANDARD=y
  CONFIG_VIRTIO_CONSOLE=y
  CONFIG_HW_RANDOM=y
@@ -198,8 +223,8 @@ CONFIG_SND=y
  CONFIG_SND_HRTIMER=y
  CONFIG_SND_SEQUENCER=y
  CONFIG_SND_SEQ_DUMMY=y
-CONFIG_SND_HDA_INTEL=y
  CONFIG_SND_HDA_HWDEP=y
+CONFIG_SND_HDA_INTEL=y
  CONFIG_HIDRAW=y
  CONFIG_HID_GYRATION=y
  CONFIG_HID_NTRIG=y
@@ -234,6 +259,7 @@ CONFIG_IRQ_REMAP=y
  CONFIG_EXT4_FS=y
  CONFIG_EXT4_FS_POSIX_ACL=y
  CONFIG_EXT4_FS_SECURITY=y
+CONFIG_XFS_FS=y
  CONFIG_QUOTA=y
  CONFIG_QUOTA_NETLINK_INTERFACE=y
  CONFIG_QFMT_V2=y
@@ -263,9 +289,12 @@ CONFIG_SECURITY_SELINUX_BOOTPARAM=y
  CONFIG_PRINTK_TIME=y
  CONFIG_DEBUG_KERNEL=y
  CONFIG_MAGIC_SYSRQ=y
-CONFIG_DEBUG_WX=y
+CONFIG_DEBUG_KMEMLEAK=y
  CONFIG_DEBUG_STACK_USAGE=y
-CONFIG_SCHEDSTATS=y
+CONFIG_KASAN=y
+CONFIG_DETECT_HUNG_TASK=y
+CONFIG_DEFAULT_HUNG_TASK_TIMEOUT=15
+CONFIG_PROVE_LOCKING=y
  CONFIG_BLK_DEV_IO_TRACE=y
  CONFIG_PROVIDE_OHCI1394_DMA_INIT=y
  CONFIG_EARLY_PRINTK_DBGP=y
