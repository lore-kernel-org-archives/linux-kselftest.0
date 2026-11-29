Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924853;
	b=VGV4GFn8donJli4QCV4klqbmrgev4sDWxc1QxY9CKtkPOV4oVuyI71GnNt3mS6lFvsBj
	 9UUARVu4CHojhiwLUGPuMftXfN+R+7/EilIx/DdypoPa+oI2cbqpPVt5PjmiATrUrNwHU
	 iviW9KgrLUV6rlfSRJ0GdvTHx2zxmOoKO8yHynPmXyAzWUKj2gGvP3gvtk6Zyq3d4aUw0
	 NxzO4cz1tCnSJ1F0OhFupcACUEZHpgQIWY5McyznJoHOHfGM2xljv4FXUimZciCV2GGnz
	 kl4U0yF5j6JBTMOEU2LfuQ27Mw19ihBZBhHi6aejRoumRBBTA4dz++ExJyJdSwQ6Kwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
	b=CfA2HTjiW3zU3HMiGIgvdyZ+WmXs0MzlSn0UtFeBLgX/nyPjqlaaXzROzLdRBR6SrVIt
	 +jh6PgXb1ycSUfSK0jnXuN2+6mexZpvqAomzUEBw5/fWBAyc/oZ1Fr3SYcYwsD5PsBFNC
	 VGCo7xnqTfUi14r4N6EcrcbRDAfemLZaJxYxIrL5NQJOcxyyiXuJ/E3y2Es0SlE5c4Y7n
	 6bJK0S9JWj/Nkv0Om/tm9X4PLypeVH5hO/m0/sRn0G8E0HyVa9Cue6vyIyCUtzZR50AO3
	 zGr1BjhIjemm21+K0CuMHgJq7fZo6XAPaZu3zxVY9ofQ56qobd5TIkvVIxC+k5By0xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmPSUiSw;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF56A606A32C
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 04:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF56A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmPSUiSw
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92110499585so83521216d6.0
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 20:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924852; x=1796529652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=WmPSUiSwqjvPde4DY2NDIteej9veB+FGndYI6r8vwmUPKUCI4bypKO+cPdczrYWyNI
         TNu3spxaGNP1ImA/WbdeKVFWkNQNz6oCyOyOxV+/CaTfI5uSrVw9xQUDYYSqY+Z7Wh6n
         iw2dhduMhSR5KY9H2WVRXe9B2s+rfgrX3UhveC5aYEX39Qrf0XH/IuqZt2uErSjChz4z
         uhYsGHUMEMlBtl0KFdwHfXxdAsMG1Ci7DgdkFfbnxPFDo+E3Ulz03PQUAJhLygu/VeGY
         OFlKeY7VU/C+PiCVP8CsuVOH/bDRfTI8xzMpSCoFCYzgL8h07MJbJtHWl7KeMdNSAh1d
         Ap+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924852; x=1796529652;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=IKlKxH76aSKaAGOz0ZfLqliTMa1MijdGVu8xcNcl9qpD/Y8iKEJnAiog9hb3HiuQjM
         ulwwoJbxbYoxlGrm29ptwLC184B3KApXOEjyfbEu7Btj74jN6Z13jxSJwoBwcZ3NLN+P
         vxPG2GwvvEtW6l8rMsGQ5gYJnj67frmomBpy4QdnMxOH1ZgBaq+DT11yUS9ToqrZcRH1
         leWD4iPTmWngEWnNJ4CBA4L9HdT6PUVFI43Nau1uadXruytY8iAzVb7ZO5QSGE2/rACk
         UOrzc7htyd/EqMScwqRgieFFdO1S55fOz4yIYX4PR7D7uXPIx7B5xdP32yC8Q4qOud2p
         EJzQ==
X-Forwarded-Encrypted: i=1; AL+hErGThCmFJjaAfp/lvD2UNCSvmiEaXiheMq0xVbi/tCkC/bYVJXsmuilD7f5/sQmWOYmZUmBnRhSV/sHjnhPSQhI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/weBjfb7IHAVleqHau5pG/e3sqTND8rCt3h6YRXktdp4sBPz9
	oXbDihjEv4286h19+JM2ptfcD6o4B5x5Mbx1u/IQjm6rDafF0Sfh+BLh
X-Gm-Gg: AZFdTZddw7T56Vpw0Blf66IX4NgjP2OXrog5Mfxtvoo6jPDQdXm7zz/amGjNkAC3ajT
	zXgRVp7V3gyHyCfJ97W5OFzTfRbKpsohJfExB1IA4//FmZK9H7GYa0keHzVnFvJ+VmafgsYmkZU
	CX/gqHYibdEcYOWksCXXWcZGuS5bJGSdNQtdOrMgrECKzHrOtbfXicroYykJwQY9jForEwtgnfw
	dRGdm6nzztYbCdf7ZNEfXcUXyBIo2wRBg7weZiRxQviXiYJ2032drg/8ryv7TuWrp9YaCQdMoGs
	Gg1wMquuowvqDdOds49+3FSC92aWTRvRQPjq9iqaXiY6aco1lOLfBbTZNFD+51E9tW1DJ+6fYqn
	znZN1dman/a7N+23J1z5YIRXFoQmzlVpvAzQO/M23HxzkW6JxrU8cEj9yjA/DJuXJICQg1asMjO
	bsXHijakrUrsUFjo+TX0RJWnp7pO3WCRtI6NOeKd2b8bcH+0DB7Pg5GFjNlc2YrBn/0DVZFUCPz
	kvV8kjqrWJ7TPhkjisdoB0UHaHlM5N5pLYxXQhFDEXJttJsIkNJ/OBI07y3vBK4WQLdZk/THwSC
	nJMyiYN8nkwPRBPoDzUn5XwQwTN/SbNhr6DGT42kA3rht5pmOc8aZAlTUrAIF5dqHvL0cTIGR6U
	USkCz
X-Received: by 2002:a05:6214:5701:b0:921:7c1a:5953 with SMTP id 6a1803df08f44-9217c1a5a29mr248977306d6.14.1795924851679;
        Sat, 28 Nov 2026 20:00:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a058aasm255473836d6.33.2026.11.28.20.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:51 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Sun, 29 Nov 2026 07:00:41 +0300
Message-ID: <20261129040041.37139-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040041.37139-1-ndokutovich@gmail.com>
References: <20261129040041.37139-1-ndokutovich@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

test_prot_none() stores a unique value in every page of a PROT_NONE mapping
through /proc/self/mem, which is a forced write.  With the default
CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports

    not ok 5 ptrace write failed

instead of skipping.  Probe the permission for a PROT_NONE mapping at the
start of the test and skip when it is denied.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..5d9dd533a575 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (proc_mem_force_write_probe(PROT_NONE) == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a PROT_NONE mapping returned EIO\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0

