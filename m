Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194418;
	b=wr5GsrmCh7X+HLFaum4Jx4+CXpEGCf3cEktzGApKgAEv7dkNrGwlEjwUWY+fh6vPLoY4
	 /EE5X106AOD+9hGpTJfHDmzPVhk8eNzCOh4FJoyrr/xeUW5UTjYC2yHNRJtHvuabvQkuB
	 ENyptDs1zViX334I8Bgn7SVeOOiyQ0EddZK6wCbnwooWTJUNLS0ArpLhPs6Vmmk6eaIQk
	 FMs9yGaqBNdmyrvBsMnMks6grZJl++xFiUF3unmPlLZ4vwrM9uAk0w0RXghRUwteZdefJ
	 RMQmddI+VLEpfOo9pz9mcBfQCRNgjqxkdcXUJqAThvmRCZLq4fPZHu/qH3+cBiWuXfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=AGomIIjks6oy6TNR+N25k/j4yycfQfUGTnKc1Aj5grk=;
	b=y/PD0RK/JeHimJewM9IrrhrYok/SuGfXmsvftBDe24WPWWm/AsE56YlqymXtnBjGaf8u
	 GR2c+FIejcb5YYFDNi9C3hXbWowNjdn5JrZBIFh365d1HaHnN6GcIY8tol/FenUgugZRS
	 jMuEiM+AFO/MioYf6+IH5IS6JjWhEmSYcamiEllfmCOgAJEH5fF/Kak3VXSCg5dTKRLwd
	 9UyI86pfpSdnlSCc05gWpKLwjHMUla+iq1+fI8yg0mfy+PYBLL0ZfYxTmusd74LNaAhOs
	 0UASrUJjP/QDPGvsg4zhyFon2HPMjeaXC2LxNylo0iIdY48RhuYtguTI2D5rmt/Dyfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=multikernel.io;
	spf=pass smtp.mailfrom=multikernel.io;
	dkim=pass header.d=multikernel-io.20260707.gappssmtp.com header.i=@multikernel-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tkk95lrn;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F6F606A31A
	for <multikernel@lists.linux.dev>; Wed,  2 Dec 2026 06:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=multikernel.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=multikernel.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=multikernel-io.20260707.gappssmtp.com header.i=@multikernel-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tkk95lrn
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so17650781eec.0
        for <multikernel@lists.linux.dev>; Tue, 01 Dec 2026 22:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=multikernel-io.20260707.gappssmtp.com; s=20260707; t=1796194417; x=1796799217; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGomIIjks6oy6TNR+N25k/j4yycfQfUGTnKc1Aj5grk=;
        b=Tkk95lrn3dbjV1GqNNa0DijIR8b5oEOqBLH0lj9t54S+0YMl7p0mKE5QK7lEZrDMiZ
         wZAvBJCh8vKPE5+hlUDdU4vh0bKSfZ3m6Z7U/mMI34jNODNIwhE64+6HBBDYang35pAx
         iPWdGuZYXA8W9i7iH/DsGd6mokIFaEx/ZxDu0rYiVY/fAuZhqHZteaDQ5FeSVnSe3Khm
         uptBI6JTlqXMyJPCTFw3b0Nalwt/8b5c9nVhurvL7/w/4Os4FNWaZ8+AJ5HCPH7mFi8y
         Xbm/KNvMTYRb/HOoHUxvhLkQFJ6HDZtLUkUcoQ3qO5KNNnMxT/Xm0t+b9WqAwkEym1+i
         MMcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194417; x=1796799217;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGomIIjks6oy6TNR+N25k/j4yycfQfUGTnKc1Aj5grk=;
        b=gYz41Mor/AsuD54KWoKoSg6N1N7HcshjBqdzEnIrxJ7eQIKZq2eY1+seD78ZrDFczd
         QYOorsCAOS/a0wzOpmNInJLsOs5wVThRrXqXNQPRSmqw+JEKG9d5K9w0i5ZL8r4sWaw1
         kAPRFuzHGnySu9B9Jq/W47+BcekeiTh2HgP9uj6weEAvidC5ayW0/KAvZ9yexz9voLMn
         +hOgbWHN1hMpAzAyIX+hchy/c4WVDdLzGNH137v10tYMA+IUTj+tTTAW3JGDhoLLd0WL
         Q18WKLY6lp+WDBAbfnFdqmAC58kl6tYF3LTnC/2lW6H3R1BoxyHrIEtyUTWlFdDG8wgj
         o5zA==
X-Gm-Message-State: APuU4Z+JuSRGI626aB7OEyKPzMd+GN2Yz2SC0kL32jfPg6uBEum2cc9H
	mW7MgxHzFzts4ZWgpLkCWS5PjGtqfdZcqRAaMNzIHuPM+oHxoHK7DNth4mYG6GLP+ZY=
X-Gm-Gg: AZFdTZcuUQBS691ohl88MmwaqOWC66lsA7AaavwVrepgg7VIC5Hr/AC6ZUzthhQZ9QY
	6FCFWOqPje73U0tLIRDPLQExVOLixMD7r0DMJvt9W6wpm+GLjd0xnhbKJVhv5FDf0Iut39Hlyng
	4FJg/2sjtf3V8FsFzNFfvqPT2Z6CVs7+jr5BqZKMczWDe6+qcuhFO92K8NH96c1/+WG8D4jSCHz
	176E95VcNMEujJOA85yU0nZCLQmG/bRYc5yPYE7gPfhyveLmerY2sQD5FIeL/vJWFs07kUkaDL3
	0Klcq6/S1WkZSAnmkBs3U4/9Z1G53fqRlZ25/+Bo3sCGGLMGECnO+qFQFHCmU3pZ0XGm9WHYeGz
	RIVrAQnCYVwetrfoFqdmDuWaAHX2Usa2MdAw6EMzO+iOxbJnhbqtxCipfSY1jfanKH9v3wrCkzo
	sZwPpb8Fo1RsrILTCFWrt3gGXbHL5awLJ1L2vpKJcUdM9PwyojOiSiH6ytb8rHGqLjg+CVlLTjH
	S6TEZnEvyLQqQ5T1w0MvG/hLbOug5mVaQW/E6npRSM4Y3Ii9FFBaqRxXaDe3ud5UzYQYI97t3mq
	qHYywzfSvomAYAa6+ITCqR06gE7U6an8cF7P1ElYEBwPkIPVzl/akMCzIW4lFM7E//P9jrADn05
	/UHrA6fY=
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr33595366eec.11.1796194417104;
        Tue, 01 Dec 2026 22:53:37 -0800 (PST)
Received: from localhost ([2601:647:4080:d44b:ad52:d54f:afd9:833a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm29263191eec.22.2026.12.01.22.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:53:36 -0800 (PST)
Date: Tue, 1 Dec 2026 22:53:35 -0800
From: Cong Wang <cwang@multikernel.io>
To: linux-kernel@vger.kernel.org
Cc: multikernel@lists.linux.dev, linux-riscv@lists.infradead.org
Subject: [ANNOUNCE] mklinux v7.0-mk6: multikernel Linux, now on RISC-V
Message-ID: <aw_Abw7wC_0aQcNM@pop-os.localdomain>
X-Mailing-List: multikernel@lists.linux.dev
List-Id: <multikernel.lists.linux.dev>
List-Post: <mailto:multikernel@lists.linux.dev>
List-Help: <mailto:multikernel+help@lists.linux.dev>
List-Subscribe: <mailto:multikernel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:multikernel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:multikernel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

mklinux v7.0-mk6 is out, together with kerf 0.6.0. mklinux is an
out-of-tree branch of Linux that lets one machine run several Linux
kernels side by side without a hypervisor. A host kernel sets aside a
pool of CPUs, memory and PCI devices, loads another kernel into it with
kexec_file_load() and starts it on those CPUs. Each kernel then runs
natively on its own share of the machine. The kernels talk over
shared-memory rings and IPIs, which carry a console, AF_VSOCK and PCI
config space access, and a kernel can take the whole machine over from
its host, which is what kernel upgrade and crash recovery are built on.
kerf is the user-space tool that drives all of this.

This release is 88 patches on top of v7.0-mk5, and the tree is 419
patches on top of v7.0.

What is new
===========

RISC-V
  Multikernel now runs on RISC-V as well as x86_64 and arm64. Harts
  are started, confirmed stopped and released through SBI HSM, and
  every started hart enters through a fence.i stub. An Image is loaded
  with kexec_file_load() and boots from a device tree the host builds
  for it. The doorbell is an SBI IPI. A spawned kernel takes its MSIs
  in the IMSIC files of its own harts, and the IOMMU of a lent device
  is given those files. A kernel is forced down through an SBI SSE
  software event where firmware has it, which reaches a hart with
  interrupts masked, and with the doorbell otherwise. RISC-V memory
  hot-remove learned to split the linear map leaves a partial removal
  ends in.

Foreign CPUs
  The pool is defined over the machine and not over the host, so it
  can hold CPUs the host kernel has no logical CPU for, such as the
  heterogeneous cores of a SpacemiT K3, and an instance can be started
  on them. They join the pool without being asked for, and the root
  device tree shows them as cpus-unclaimed with one node per kind
  under /cpu-kinds. Every CPU of an instance must be of one kind. On
  RISC-V the harts the device tree leaves out are discovered through
  SBI.

AMD IOMMU
  What VT-d got in v7.0-mk5 now holds on AMD. The host describes its
  IOMMUs to another kernel and writes the remapping entries of a lent
  function, a spawned kernel remaps its interrupts behind the host's
  IOMMUs, and a kernel that took the machine over claims them. On both
  vendors a spawned kernel's interrupts are remapped behind a bridge's
  alias.

Kernel file descriptors
  kexec_file_load() returns a file descriptor for the kernel it
  loads an image for, and KEXEC_FILE_MK_OPEN returns one for any
  instance that exists. An instance is started, halted and inspected
  through ioctls on it. A start can bring its own command line, which
  replaces the loaded one for that run, so boot parameters change
  without loading the image again. A graceful halt waits as long as
  its caller says.

Isolation
  Root in a spawned kernel can no longer reach the rest of the machine
  through /dev/mem, /dev/port, iopl(), ioperm() or TIOCSSERIAL, until
  that kernel has fenced its host and taken the machine over. An
  instance gets a message ring to the host only if it asks for one, so
  a static partition that no kernel can message can be created.

Devices
  The PCI functions of an IOMMU group are lent together, with one
  owner and one domain, and a group that holds a bridge is not lent.
  An instance can read the expansion ROM of a function lent to it,
  which a GPU driver needs for its video BIOS.

Faulty CPUs
  A core that dies of an AMD core parity error is marked in its park
  cells, which every later kernel on the machine inherits. A kernel
  that takes over shows the marked CPUs to user space in a
  multikernel,faults node, so that it can leave them out.

kerf 0.6.0
  Spawned kernels can be locked down. "kerf start --lockdown" boots
  one at either of the kernel's two lockdown levels, and "--deny" adds
  individual confidentiality restrictions on top of integrity,
  enforced inside the spawned kernel by kerf-init with a BPF LSM
  program before the entrypoint runs. Everything that is a boot
  parameter is now chosen per run on "kerf start": lockdown, console,
  network, entrypoint and extra parameters. kerf runs on RISC-V hosts,
  and the new "kerf cpus" lists every CPU with its physical ID, its
  NUMA node and who holds it.

ABI change
==========

The reboot() commands that started and halted an instance are removed,
and so is /proc/kimage. A loader has to use the descriptor that
kexec_file_load() returns and its ioctls: KEXEC_MK_IOC_START,
KEXEC_MK_IOC_HALT, KEXEC_MK_IOC_INFO and KEXEC_MK_IOC_CMDLINE. A
spawned kernel can fence its host, with KEXEC_MK_IOC_FENCE, only when
the host started it with KEXEC_MK_START_MAY_FENCE. A running instance
cannot be unloaded.

kerf 0.6.0 uses the descriptor, so it needs v7.0-mk6, and kerf 0.5.0
does not work on v7.0-mk6. Its command line changed as well: the
network and console options moved from "kerf load" to "kerf start", and
a spawned kernel now powers off when its entrypoint exits, as a
container does. The kerf release page has the full list.

Getting it
==========

  git:      https://github.com/multikernel/linux.git, tag v7.0-mk6
  release:  https://github.com/multikernel/linux/releases/tag/v7.0-mk6
  kerf:     https://github.com/multikernel/kerf/releases/tag/v0.6.0
  docs:     Documentation/multikernel/ in the tree

The release page has the full change list and deb and rpm packages for
x86_64 and arm64, built with the Ubuntu 26.04 generic config plus
CONFIG_MULTIKERNEL=y.

Known limitations
=================

- A RISC-V instance gets PCI devices only, no platform devices, as on
  arm64.
- There are no prebuilt packages for RISC-V yet; the kernel has to be
  built from the tag.
- The prebuilt packages have no debug info, hence no BTF, and are not
  Secure Boot signed. "kerf start --deny" needs BPF LSM and BTF in the
  spawned kernel, so it needs a kernel built with them.
- The in-tree DAXFS is removed; it is maintained as an out-of-tree
  module.

Testing, bug reports and review are all welcome, on the list or in the
issue tracker at https://github.com/multikernel/linux/issues.

Thanks,
Cong
