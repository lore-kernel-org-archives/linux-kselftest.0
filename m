Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802880;
	b=dTbJ6UTwlSc0hF+A2DIydAa50MHShFqbMBIBxHfi1XPJNkTefB6zSFtVsxVVnZ+4qjq4
	 6eQlhwYSuB/KdhaCLlPXRSGuFKKwZgkXF/iuhrtB6WYhIF40f/0U16ZpV3y3LT6L91/dd
	 Zyq6gd3aJceBeqQqfCBef2CSE3cM5v9awfCIg4BnnzE1Qdxn5UKJRtLczj6/+yL+bd3eO
	 SKB/Ax5xZ8japWjk4qiuPOQK8JIwuBaSAhgUVmOrFtCnODoIdCSeDaLjDJ+CuE7zfJwtX
	 VgG+3+KzI7m2y1XoEmPenpO8l0+9KFKqt2r3QhZNQM/wYTEc57IkmbesnUXmciWkSLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
	b=IlXzPOX7k68OmS6W0XW1sgIM/zsNnlnPB1909oTWKxgwlEdbZdFMmHzeIi76JMwUHWj6
	 5Xf1lUJqHmVXz7Prf0InptoWrVchW+QtimXnootzNvdZx4sv/iDi22hWSVJKv7/L82WI2
	 SDKv1kEDrV1LWcznSkK+JsmEwdRqoTzTfDo272J9YrPltYWJmo7Zof+qVzWZCRkU84Cn2
	 4qDY6AOtQUGPcVatpfGNRKhqXPSgFuo8PPaTe6s/FXLlDp7eA7irEDFxplBgM/vzT17xC
	 tv4K4S8A7vyGgLxdXB20qOPrvLWc49QbrLqSvkF09bKcazqxr4ozY+7KWzAzg3wZDsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C6T6nAwJ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8284606A333
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 21:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8284606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C6T6nAwJ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so438866f8f.2
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 13:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802878; x=1798407678; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
        b=C6T6nAwJnlItlHGCeqpzboloiE9n55vGGcpfG6rKFVz5Ue/CrCj9MpzZfj+1qPxrsM
         ONb0tszn855/slp+G44llfakhIu0kW2NRhazWJTCqZw5SK/EcvCDXjYrEMqOwPBiH3EQ
         qSTj8ybYXAJz4tk4ZyqE0Nsce2Z7TITF0PYpE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802878; x=1798407678;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u+SbWNKwsngrc9JC2HUHFmZ4St1hnqrDBDtH8lLcQ7U=;
        b=MN3R0rSs6c2SpJimmUOQZ11GoV03ruKJjBjjvh4WSId0v2t6zXeOHkslQoQDLi7nSS
         Es+nUAuShbr8CFffv/XJkNnHkd3EleUeGhVMvhqcsyEzrvaVBVPB+Lb1T3G/t3ZE+OMs
         m0km4j7Gnq3CxVEDj80gRzpEg7h9jYGFvDI7Rr7+s8mp7CxNt4dbzyD/O1vzcWDKX8DU
         rkv7o2RHwM3D3qWkUd/P7YQJrj4H6hA876V8TUcZQJ+3J3KiygNGoN5kzyHzWN2lFHvE
         XMYbq0BQINX7ko8VZA4QB8AA3GjYF5fFKE+Dwuf5ZdAcY7tMQN1KHwC8bMmH6ndK9OI7
         Gfmw==
X-Forwarded-Encrypted: i=1; AL+hErGyHN5YiXyAx1XKDd9wbmeDBq7L0+5kcw4A33XDB9VAdMo+FReaMazl2GZY0lSKan3sgAzezrgGC2Co9KDsPQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+JywzFbyPjEWCDQveN1+1S4IeUou29Vab0zLagZ09MumIJ9IU
	0kYNjAfJ3RUKqJq8vNnt4GufjJ2HjaGLERD5fmnOAuRSjqFgf5x/kAUsYNPPxxwi75s=
X-Gm-Gg: AZFdTZdslwptJTBt5xj+h1bCZSnmDFmT4W/rjeYJztMQ8l0S5KGgTqeBQzw2wcJIbKa
	UYyuJyfogOUxEk2OZxRzKvjM7mPY1VbU8pM+sdO7ocZ02Bg1eRu+9Re942y2chc5sXW1IihFbLn
	WJDpVuLTlPDm4Sxr771K8asn6dbpCUB11Rnvt0t2rhtEwmCNod6j6Uk0rfJKct02oyzmktjXTej
	hjQm6Xlq3OOQazpzLXV72F7zJ4AVC3LaHmmIREsz0cyiVcxca/XwvMf07RpQrdwm/ItsPunJbUh
	L/gUTlFeW/67jbmiu/KWywcDzltkZ6F6nzEos+C/BnMjNoXKgpvOIX0iWL+tHyXfC1vHWqCcf8u
	xchmTLBaSCFoGlDcP3QmXJTLH2A5/0dxzFi7wJQuwb0FBqFOWwebPnpE8J8RNlGQ574Xu4zLEgv
	JSryEmZog9jGg4CpGwMXYGmy3lFtLu5yGHvwZEAFwATnQU6FzroFmas0Vz8bdJ9X+7OSg0ADAi+
	Mv29S12yFIbMJFG5wcFsABjp5mjrQmc5yMQYMDQp4cYU4R8ehOAOCBMndZr952EIaHPKss1D37T
	s6KDDvSBYu6T129xl3I7VD5Jyy0yDMAspm7HVnC2lz+cM+fc6t97jlE8PJmEjVYsl+4mcb+CjSr
	h2RPm/T1H6fHzyGpSwY8L40f1py5taho/Xs+Dn+ur58cX28+8sfmGEd/NmRxIKL8sQOloqZ5XPZ
	PaUZSle0mIKu2vMOpw4mCIDiEv8Z4ZDvC9YdNZAxAvzEmpTPGeNtibVRmcSChOzN2DlEqM3gg/4
	ZWLggZxO0fsbLTtOq3hdXQ+fQkpJI7UiOr0yC8QPGM=
X-Received: by 2002:a05:6000:41dd:b0:4a6:67e2:5c6d with SMTP id ffacd0b85a97d-4eef68d0712mr8061585f8f.13.1797802877387;
        Sun, 20 Dec 2026 13:41:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm12905420f8f.53.2026.12.20.13.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:14 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:12 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 0/8] kho, liveupdate: KHO/LUO observability
Message-ID: <cover.1797802756.git.chris@chrisdown.name>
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

 Documentation/ABI/testing/sysfs-kernel-kho    |  27 ++
 .../ABI/testing/sysfs-kernel-liveupdate       |  56 ++++
 Documentation/admin-guide/mm/kho.rst          |  11 +
 Documentation/userspace-api/liveupdate.rst    |   9 +
 MAINTAINERS                                   |   2 +
 kernel/liveupdate/Makefile                    |   6 +-
 kernel/liveupdate/kho_core.c                  |  34 +++
 kernel/liveupdate/kho_internal.h              |  10 +
 kernel/liveupdate/kho_sysfs.c                 |  70 +++++
 kernel/liveupdate/luo_core.c                  |   7 +
 kernel/liveupdate/luo_file.c                  |  16 +-
 kernel/liveupdate/luo_internal.h              |  42 +++
 kernel/liveupdate/luo_session.c               |   7 +
 kernel/liveupdate/luo_sysfs.c                 | 122 +++++++++
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 258 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 19 files changed, 682 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/kho_sysfs.c
 create mode 100644 kernel/liveupdate/luo_sysfs.c
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.56.1

