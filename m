Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782956;
	b=UY44etm7CppOsurUcROTrkxqAFJR46/d58JlNuEsYTKggd5078dBTwCAucfMKGy1S4uo
	 yLI6wo/tOFhxMPWOu0HCQBX5w7XbYkMQk8ocU7Yxjv6/HfxBbQer2xAWeo8jRMlgev3gr
	 5Hb4+WRgPFfUxVJrEs7n59jNiycqsWTNpxj867yhOMykkhh4JXmloz3WqYdORMfDf/zO5
	 GDZW1xmzWhaAKewh6L+dGtw9tBP78jSzYe6JMwiIEYUrY5w/qMEzUEzKkpnIy9V9AG61F
	 KwnDCvh1N4xbgqQ+ofiuja+Ui4SoBgOIZpUQbZGuvrKKIjwUuc5ozGPUIxdjA3cNcNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
	b=2U6MFoDk0I6WSCIpwukmiN6d44NsA2mVGfnuMD3624QuODu0t7Rmx3RhBAssLdTm8acT
	 zOF2L3fSgFpYfaFhEPV5XFIKA440G1nqixNfZw9+/qQZsR/vgCGMMFL3LTY0JWCSTrM4t
	 X+HG/duiWB32byQJYsAhMAGXzB4mCAvR17WVO7DvDehr3HLeWMnUn828m42HWAOjd/DA2
	 4hOdn2AwJVmaC5igTCma/P1ivZgjhI5xD+Se0CmSVS/ezEr/CI4H7X5KZuE9aC+j7tjuh
	 IXbFZ7PPcipEQWyHBFjnBTURNR4Ndtb/7ocuXIyDO7X49ON4pVu5x4Bd3JqtQ5s2Izw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vHrn3rIi;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37230606A684
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 05:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37230606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vHrn3rIi
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso6423555e9.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 21:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782954; x=1799387754; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=vHrn3rIijTsA7Co4V8B1iGk4StveBCqYtDGaodRxlTblRAsOM/Zg+QVk/4ozucgwNT
         W/ol43bGLKf2VO2e21V19SAbo3ghm8FT2eB9E54rCAcQY8Gk9WiZjhvEIyZtp3HCmElK
         ZU3D/Llsng0KwwkVMouRAhZZfbvj1VFDk380o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782954; x=1799387754;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=WKp+NW/9NnjYyLoY/We3xlg0WCaCkL2fGqHKi51S7SLE+L4hZA6UKxR3uj+ZalaRQX
         T9LfirKsDmi/3VV0Vaxqs8DBB42Wv1DLgg3oH4WH11HomZiEf6ILarj1pQOzoXpIpfv4
         I/KxSFmpjIsyj0jSlIrk5lhop8x8nNGK/3I/+X4dtO7/6VU84G6y5vQL+w9+GV06UFTL
         IWm/cbYXqD3RkoompAZkCDFmnjUzJtqvdZkbtKpjREdXWSrxGoIfiebN9CdRXNb6Wf4S
         q6kSNH7OGOQ8GewejRsHzDuwxS60Txdls1VCre2W1WloD7KyWCZV11gAQ8+Xi1YSkn2n
         airg==
X-Forwarded-Encrypted: i=1; AL+hErEjzDQ72SCtwY8COakiXfHjkPRfiSP7Dpdsuw2EQ6uRbpm2t1rGUY0/ghFhUW+XnqiWbNNl6N9lDdHPv86BbjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1ukXidW1KbEQ6Zzo/A9xecsGfCLiZjeO01ai+Amabi8sgdUdJ
	6qzVTkQi1BUfhUuzG2+RTxqJM41eOs0XJ4f9JaAKutS5giLbvAt99CpfmQ6iePvOlDM=
X-Gm-Gg: AZFdTZe2RRrA+td2tMBnoFtZ0p2NDC0lBK7Usn8AeP84G9QtpFbeBVq6HtEF6rA6Le7
	lo+8OOvlZrfdjw5Nypki/wtilC01951GYoOO/lfSW0o9jQSn8KQs4PN5PZiI86JFb1kAjUengGt
	+f8fDQkXcUwzz1ahFhl1GfdNKQGWjw/Fc/bH95e+dk8tvJQMH8fopF4Kv7BE3JkKE79/Q4p5t6t
	E18qypg0WkymWhMLYv2yc+nuIAyk1DaftrC9GiLoU24D8rw/y0DdWuxxPLNSt7u3D5mjtwOLEMS
	f8rvbaIXGqlwaHaaOZDLmj/X6mjG7djspDPKBEyJEdeAVUlMl5mq+pUoT4Ioc0NvvHeSlrwUq1k
	XDSOlP6IcDE3eev6SY0x7P+eOLS1JCjI4XuKh4GDJnBo4EiElDDY4MnUNVxtQzFV6eKYGmE8gX4
	9NOWTbHqpLHdDNTyipmUwimRBl5UQHcRpdXVreOj0V3EO1+ave/RyfCPH+7x8chbVxQxviQDi+i
	OfWQRrZS6xOmTHhSHImY8+LSF5w79N7FdHzuOzwiRxAG2XmeOA5XPtp1gy99oQ3vmcUiRJCCHRd
	nCTFRl9dARRuTCDjy5XLpxBDcEwoAEJfYXQmIFxV+GCPzqp4pfGTqM4vYM3StEHLrtGX5Qsq8Ni
	4Xj0AMI8JIEpSl/cDK8s5MZg1MuuhtmnSYiTr9mFh9Nb40p8uCkptIrKd7J+8e0x8TBYwb9LszK
	TWIMYD9YuDEacDCNyLxZzH4+e7JiFnswMN3KD46VYOTbCLu5/icCRBIiUCdFtDiVOeaOr2xwIV8
	fGzFkquACNDtx17CGc53lsSEi3r+l7p
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr489444125e9.24.1798782954213;
        Thu, 31 Dec 2026 21:55:54 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm338379225e9.3.2026.12.31.21.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:55:53 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:41 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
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
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_3fgOq6G1aJuJ@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <179856772924.942462.14275840306563670068.b4-review@b4>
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
In-Reply-To: <179856772924.942462.14275840306563670068.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Let's make this a bit more defensive. Only skip setting "failed" when
>both "linux,kho-fdt" and "linux,kho-bootmem" are absent:

Hmm, II wonder if it should only skip on linux,kho-fdt? Take the following
example:

1. A kernel that uses linux,kho-bootmem (eg. v7.4) does a kexec with KHO
   back to v7.3, which gets both properties.
2. v7.3 then does a kexec to a newer kernel without KHO. It removes
   linux,kho-fdt, but doesn't know about linux,kho-bootmem at all

I tried this with your version, and the last kernel reads "failed" even
though nothing was handed over to it. With only this check at the top the
result seems more correct:

    if (!of_get_flat_dt_prop(node, "linux,kho-fdt", NULL))
        return;

Does that sound reasonable to you?

Thanks and happy new year!

Chris
