Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561227;
	b=xpF5BxEVrn+plyml3Z2pAnWp7j7zd5jq09aS7Lp5zmeqR6aRNRzrjGyW73EQOplxKh4+
	 Xqh/nm87P7FJ6oEor64AAWcemfj9vrbJ/LsSEwl2F2Zd91XV/g2317TfESkN8XBC6WdJN
	 gbZNMtr4Ow92FdVCcSskp84THCafQkGWFloyxqXtOkW5ashJ5kLn+42BvLKQRvraHYwq+
	 Mzz6bWsqejJUniuqOYwt1TCSE35sMIMjAvLKsrbxE5q/Zbwa0xUB6+UoHCdZcC+LNz7UJ
	 mnskl7EjLD0BLbMXlwA0IZfaUcskZNAJP/9dcwt4RLKutf4pYVO44a0r7b55Dg38aXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
	b=jF4ZSjtnu8k81kssvLMP0BVuMrrefpC4TaH1Xi01yOuosnZGvlmUFESXZxHOp467eUqS
	 ilahRONi8z+f+hYzu09y000gDfNrPjbWM3zaU6lantd1Qi9T4E0xZyd+XQL7y3A/LWxep
	 Y/1mqqHH60BgO8CZVQMmxfyKcenQCH5J+Mp54QD5eWlpolu0bQtTujW/hGllHf0DNuyWU
	 W8sRoDjouCZ1pBT9D9tDeEcfRHw37apeNgv8bZiecqau5c4e2175Y5oxzxWQsdAK1lOxz
	 hXHD4Vv4p0LLKCPKm9l2nU6pCd7qtPT00gaszoOBeWELodUUpeXpUnUq/Lmc8CjEMcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CuHBQcO9;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C1E606B217
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 16:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C1E606B217
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CuHBQcO9
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so56761705e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 08:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561225; x=1799166025; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
        b=CuHBQcO9FiSI0kDizDzqxEUMxlCgdnQbHpSMtHIs8nr5SPxF9gk/JcumQNuAAnEeV7
         ZRxa31FOQNi/O+cjUUz3zG4Ge7aPtkFjjgAvtVMOSBvfO+ws2VRaOrlU28CT2ax4ugj/
         ibQtn4Z7TE/2s+JCKESnB0laApmDADOiwaQeY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561225; x=1799166025;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
        b=zCldqesVOJDX9z7IjrqWSlDLPTih6n7fW+pWJDIjdRzaK5Og9qKsIPLML+ed5MNs96
         7B3Fcwm/lcaQcjodbTvyZ5u84cdeoOoybAYBDFMXqyINlvJiD2L6XZTVjD7fAGtFNPKZ
         0Kw+bMPQ0siCGtF2We5kTLo8CHwLSpZj7BCsDJJ0StAeQA+Nzee/lKVZ3WOZ9ClVei+Q
         r4VE+uKA4WVxX9f8ClbMZUiFLid6CXGdX+6qXTQ6MhuLe39HfX/PgwkDj4siNYZJgsTI
         ZzERktJGsPce4dz5noxHWAMb939IpLrljY+Z/VFURftXX40jhHh7c+7+3JdNcp0BNGkg
         VLBQ==
X-Forwarded-Encrypted: i=1; AL+hErHyh4XAlIoXs+rl3qIWZuQL8/Gd9y8qwk5AzLHhpT9EyxVxrtyHrjQhs9ffoyFQAm1k1XmDf3yff6Ko50ae7QE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn3znXrE8t8Zq/JhgalzB0C8Jp1Obl425XxlIG6wYisYqzkDBF
	cr/eZb8AUcYTXd9YdNQoiHxJqsedAemrci2/B2xsytfXmOhV4QE+JJqXj9ePUb115tY=
X-Gm-Gg: AZFdTZefGlUh72lZNfF9Jo5MvBtMFdAAyacx2LSjQNeKiYjK4xnrnb0gxMeG/lTZrUy
	gDpEUJ2bve4SFW+XK+XXl8kAnVEx6K58jdrMPZQRo9/mSs+9KTezXcLm7Lj+oORpuHd9g+HNWTi
	kQs8OvbpMkQbuDo0tAw4cN4V40vr1HkXmYJ8HYX8ISIaNKR9DYzE5Gt7GvTbXXLZoCskMD1ri2V
	nms3M0LHwA5TrZAfU1vO7ffieOgxg2tvgpfOUBhWNQxqzXVsOB15el1jQJpwPSLnBvUVBN3RDU1
	maWJH3E1gPwEtssm1C4I189U41AKzIcUTWHZAdMVBBGx6TWtbpfT6SiLpAJvUDyF624zi42ICdb
	4DrlAJlovHz2ZjnqTKeDhc3hAW9Ps52H1dJis5W+rMvwEJF1GfSrLxRQYfoRSw1KMRE0J9dyZli
	v6TYhGrUpBFX0/WnTTRojF7LYbebtrhELXQc90pvqtobBe2tox1uinaS/lw1Wc/hbtv2PKLQ/3x
	2LHfmIS8p9+ltF/Q4paXJWRRyKySqlG/z3gECvC50+caJ8JOlLa+GFK2bBZpysLmoAV4h/eSUqc
	CAIAijJgGyvQF5nWcUQUs8bfRtnLkf7PfgjMDi5mewTh72CnK8okFvmYcZ2EtQOx5NcXh5DfqbJ
	b8j1CpmhEghOi3QXxJo/1EhUZUadqGxkY4HVrU1Q3b7Hi9pfupG0DkKixDE4/xPXO3dB8mmHHEP
	FXT0VW9sX/9t7gl8axdKxAt8SA3Bcut3I2+IEkeKE2Lbw+ww4+07FcppyFWxn2AO2UiBoWi24mY
	KdHsVcftiq/ArXCfRRRWVg2Fe8VHD1Ree0=
X-Received: by 2002:a05:600d:8:b0:4bd:cc44:b2c5 with SMTP id 5b1f17b1804b1-4bdcf8aae8cmr289135845e9.16.1798561224785;
        Tue, 29 Dec 2026 08:20:24 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm797094925e9.12.2026.12.29.08.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:24 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 0/8] kho, liveupdate: KHO/LUO observability
Message-ID: <cover.1798561164.git.chris@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

At Meta, we are moving towards using live update on hypervisors whose
VMs can't be migrated away first. We also want to preserve service fd
stores across systemctl kexec.

Our kernel rollout is driven by health checks from each host. For
example, an increase in rejected handovers or retrieval failures may be
a reason to stop a rollout, and the sequence number helps us understand
what is happening on which hosts. The series exposes:

- whether the new kernel accepted the incoming handover
- how much of the preserved memory has been restored
- whether LUO could give back the state that userspace handed over

We expose these in sysfs so the collector can read them without opening
/dev/liveupdate, which starts deserialisation, or depending on debugfs
or the kernel log.

I also noticed that the incoming kexec metadata page stays reserved
after boot, so free it once its contents have been copied.

v4:

- Count the sessions and files once at boot from the metadata handed over,
  so the counts are there before the first open (Pasha)
- Report a handover as failed when early_init_dt_check_kho() or add_kho()
  gives up on it before kho_populate() (Pasha)
- Set up the files from luo_late_startup() and kho_init() instead of
  separate initcalls, and only build them with CONFIG_SYSFS (Pasha)
- Rename struct luo_incoming_stats to struct luo_incoming (Mike)
- Count memory as preserved as soon as it is reserved (Pasha)
- Turn the states in the ABI files into lists to fix the htmldocs errors
  (Pasha, kernel test robot)
- Clarify in the ABI files what "revived" means and what the counters and
  sizes include (Pasha)
- Skip the selftest when LUO or sysfs is unavailable, and also check the
  counts before the first open, a repeated retrieve and an unknown token
  (Pasha)

v3:

- Move the LUO files from the misc device to
  /sys/kernel/liveupdate/incoming/, set up in luo_sysfs.c (Pasha, Mike)
- Split the LUO sysfs patch into the sysfs plumbing with incoming/state and
  the session and file counters (Mike)
- Give sessions and files a directory each inside incoming/ (Mike)
- Mention sysfs in the subjects, use the imperative and take the
  liveupdate.rst wording (Mike)
- Start the KHO state as "none", set it to "failed" in kho_populate() and
  only to "revived" in kho_memory_init() (Mike)
- Keep preserved_size when the preserved memory walk fails, and drop the
  casts in the size helpers (Mike)
- Say in the ABI that memory used in place, such as a reserve_mem region,
  never counts as restored
- Use liveupdate@lists.linux.dev as the contact in the ABI files (Pasha)

v2:

- Rebase onto the current liveupdate next
- Free the metadata page without reordering kho_init(), now that
  kho/in/sub_fdts is gone (Pasha)
- Drop the Fixes tag from the metadata page patch (Pasha)
- Drop the bootmem size patch and its selftest (Pratyush)
- Move the KHO files to /sys/kernel/kho/incoming/, set up by KHO in
  kho_sysfs.c, so kexec_core.c is no longer touched (Mike)

v3: https://lore.kernel.org/r/cover.1797802756.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1795857773.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1794383544.git.chris@chrisdown.name

Chris Down (8):
  kho: reclaim the metadata page left reserved after kexec
  liveupdate: expose incoming session state in sysfs
  liveupdate: add sysfs counters for incoming sessions and files
  selftests/liveupdate: catch incorrect file accounting across kexec
  kho: expose handover status in sysfs
  kho: report how much handover memory is preserved and restored
  liveupdate: expose the sequence number for consecutive live updates
  selftests/liveupdate: check handover revival, sequence and memory
    stats

 Documentation/ABI/testing/sysfs-kernel-kho    |  31 ++
 .../ABI/testing/sysfs-kernel-liveupdate       |  57 ++++
 Documentation/admin-guide/mm/kho.rst          |  11 +
 Documentation/userspace-api/liveupdate.rst    |   9 +
 MAINTAINERS                                   |   2 +
 arch/x86/kernel/setup.c                       |   1 +
 drivers/of/fdt.c                              |   4 +-
 include/linux/kexec_handover.h                |   3 +
 kernel/liveupdate/Makefile                    |   3 +
 kernel/liveupdate/kho_core.c                  |  44 +++
 kernel/liveupdate/kho_internal.h              |  16 +
 kernel/liveupdate/kho_sysfs.c                 |  65 ++++
 kernel/liveupdate/luo_core.c                  |  16 +-
 kernel/liveupdate/luo_file.c                  |  17 +-
 kernel/liveupdate/luo_internal.h              |  49 +++
 kernel/liveupdate/luo_session.c               |  11 +
 kernel/liveupdate/luo_sysfs.c                 | 131 ++++++++
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 306 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 22 files changed, 780 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/kho_sysfs.c
 create mode 100644 kernel/liveupdate/luo_sysfs.c
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.98.0

