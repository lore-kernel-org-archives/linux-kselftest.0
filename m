Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561233;
	b=Dq4e60EHU7qmk2c/dZ4a3+xreyakiYoVe6jpYld8aU/mIjqySfOhXgBk0btPn0blT6Dg
	 umv2FMRqwHgPuPg7ssASDtyN+TvwjSvM0GQYix7Kt97m9c/zVhfFF/MfpWs0tmzgNWdxz
	 M5ZCzNZJx/ZJF9JFthCUnjJbDmXrDHbpouOLdx2zQ0Gd6e3MJrZEqCrDIXUPaJDipYMNQ
	 S+Yx5a/gPU7YZAKHLZGYWnOy0OkfUer7CwuNW5xMSD3KbxyHpt0B2MHKdpj8YF2iH2KRd
	 uC8euQJfTz8P01n/i9X2Ht3sKIP1WDPR5AZ4oRRK77JTupyMlksDLqHYBKuB0BORGvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
	b=cKBZzctx64dOJaykywJczYCsGY1KKI6Due/iaGIjAoXJ84sO2Uc61tYYUkYmVEReFCK+
	 LZwDDVsRLYWQNdmDFrW4MmOlolvabHa7MidmD4MikeTtSJU8B0AgFrwyGudRrxoyVhvo3
	 ODtlfxIIGrHzTkGDOf62eURfSfCNVlrBdUmsKAlyQyG+FhkvpLmT3Ols6/DVIJuvgiqeP
	 EsljdVz86X2kBMBHcK+oRWutOpHWspsfvbQOLBjxqeRY+FQxd6zbwm73BIjQiUA0dUNpA
	 9+FGfk2CGJbyP/AugWgyJ8Sw51/hoRwiqoADAatYfTQAh+j7mJoxjNhb5sovOrS/PVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ayAYh1go;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDB2606A6A4
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 16:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDB2606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ayAYh1go
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so4423377f8f.2
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 08:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561231; x=1799166031; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=ayAYh1go1p7Tki30NWlFUgZwRjA/mL335aIHpYpXCX5Z2ScsGqnrDdzryzpJl5m93k
         5g88RTmM3cdMjxDMcvUieq2jcGk81fVpsl5srLxzmMdw/X3+ByQj63F2WOD/NrInAEmu
         HFknIOfZYamZ4kn6b8Vge+S2Yiy3F46qkH9P8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561231; x=1799166031;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=xYnvPG4KT8fd30Wa7+YdpmPEFOmXbOdmSNb6e5DiSQzYfjBzbTHipEKp2kku/0L/Mh
         Sf4+TgU8m3SlA/TRocRLjZivJR+R56UKDGOS9mUW5WYUSco+1gcytBhsGK0SnjLjOuhC
         z24Q24XeMa/4ntw2f1P50Irp5wKd11WrA9EPy81NE70JTe5MDOqnb6To8+9Bo0Ch8bTu
         KAMwx1J7gLC3lBB4r8ZLZ66zMNzhPoqn7eHZGslOs2RofGk5egyCGHBz0MfzDQER3GxK
         HsGcfd5vcFuwWYKrEmztFsVwtL2VrYPCV/6+qtU78fVOkNKUDKN5D/6lOLyCIim37ZeM
         hu6A==
X-Forwarded-Encrypted: i=1; AL+hErHtIANLrHm3at1GDI74LYIkLbeIWak08c72oG7k25ZrNJOoLn97ByPfT5rDlzvnp2dlOW6RnvhAkZgQRzthfp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkRoYZyJ/e+UU6v0JxGQu1yE4SO8GJd9niCpN/mlB1/r9VY6uK
	dlzKX308dgrfbfn1AkMKDOxiXoMbG9ozpTY2ez3y41KljsoMzxQrQ1Nfyh7NM5ZtaqU=
X-Gm-Gg: AZFdTZfgMkpI59BR9UqrMhuS8cXIw8F2HIZ9XZ//QfDmmU73ypkI59Hh2epkHMRdBIA
	/fkYmYrhxi/4ZoMCLuY2jg86/lM3yoBJ7VE2y6pkzZerUef8y90WN8BKqNVdSS/iibjU1ncj5Vm
	F0TVqSfI/38wHeLgop8SO+hhLg5OdQGkq5gUySyhbqfl4vkEUmua9pe8YlkrRut/LySjonJJaO6
	wrW4DRLFQX0yfkOL2/btibC5iAqPuQ2nbcZ0RugGLu0vhpo36eyrIARfmLxakVKpcYPZah7BhLZ
	ZUPLK3D5GM8ZCh0fmOilYcoWG1EhCZ6Fs7TCuNZ1De/1lRIimT9uEpz9lYVEZSgzeHwehdAK9HA
	TfrCiVE9m5rTlxjMhCzB5ACY4q2BfKAFKiJDL1CMQyAcL0UPQo1B27oDHlJOT7sUkkQ9AK2oqoD
	WSnt68mrC27nOYBaLGa56cRyWKnzc11oNp4G1VWLFl6AmxJU99Ei7tNvqQbX6iha3QeNjjXl0+M
	lJNrY3PoyWXxpLMHsL4jgITmsZts5Fqo2t+DJYMcKCLAPzdstGbTXLEvJT85itV1E8TwQNN0qM7
	8fD6N8CYNm+KHCQWaD0oci3+kvKzdmVz9KzqPykzCU2d420sueAEeezpu7g33CbGTJm99IEyRse
	yPfAAIl9+4EMQH4ysAbtHXpt9Sqjkuixfe5zxOfmiocJzyrr5+kaH+PjGLjad2LUhSVjJDLeYAY
	r0JjpSxKcRXYtJWrYKfzEfVVm3oiO8YCgysR7JgKBRqlmAPJxWQJ83I4wPM40+NE/JGxaO489RX
	1d14KGVmKRTng==
X-Received: by 2002:a05:6000:29d6:b0:4f1:5e7e:a9f1 with SMTP id ffacd0b85a97d-4f15e7eb417mr13100678f8f.21.1798561231054;
        Tue, 29 Dec 2026 08:20:31 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm49680910f8f.48.2026.12.29.08.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:30 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:20 +0000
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
Subject: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..22e4d11052cc 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.98.0

