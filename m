Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468609;
	b=1oFYqVEIdmRofDYyd84t5kQqZFZj4qYUMGsBoBA+nAaQ5+fgrSerdUgJa9CC37NuY3B9
	 nI8IhzjNGHWMvcJbOVBl+txbXZpYE9wQ6LJD9iVFKRnxdINiBD+MrQC9H6SzZXTFIdT34
	 RuIblzqI1QxXTjdYqus8SjlNhYNIvNiXJ7YuO+S/T1Y40kBgk7KAscTPAsfsMlc4Fdx9O
	 on0h7LAmrjmcT81M/fNiVLLmcALTpf6F/DOypJNeV4y+vSQRzOlW7Wtk0AbZdN5SYBVc3
	 Tulrze6L4Exh9h4K4oigkuPCNzFXp4M1LVAksCRjTd9opLC8CE+2PSl/jRI+pMxQF1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468609;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bbt/xxcfA/HJH/mOzrqAWxYLtUTLYP++pju1TERtQYY=;
	b=p9oXZhLVvZewHvyDP+LcbVviXkuFANpZA+XA5fVO/kD4oqxLs/n0arwLUCmmbmGatuLz
	 LRhGN5d71Wh1um5/OPWMXSHl+WtdLsi3fWWeD45KXJuBuo5fwW3p+kHBoITJZhMkYqm8f
	 l5a9Nr+Tc2/ZrEcWXSZWmya4fFNMIth4wNv4mTcnR/7SSf13q+AiS3muxutnjCR6+VGr8
	 YUWQ9m5fv5dNdTx+GJTLNGsMX0cKoTp4dpZMk+4uAcdss4hfnZQ6bKlrLPLslDNQKXedw
	 Tya7Rq7XADGSyKbApUhIvpVIr+9YvTGN60SyE2bltoiah3LtXDI4ZUJJTV6vLGCmczg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhxHB2wt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1B6606A31D;
	Thu, 17 Dec 2026 00:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhxHB2wt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 457041F00936;
	Thu, 17 Dec 2026 00:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468608;
	bh=Bbt/xxcfA/HJH/mOzrqAWxYLtUTLYP++pju1TERtQYY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lhxHB2wtfMvRMk4RMfTHHWhe5F7LhiKAp+S+v+kn3Hmq/JABmCtVKqaN/VsGo+Y5z
	 ES8IaRPiVt/P6k/zUhcPsR9rcs/4bvtScHRchoHshL3i1I1X1p++An3dDd1nf5ilDV
	 r/rhaMzluKSQyDTK75/sORUbdmFKH06DBrJ00EU63uIDXS6JaAfZEP24jnCwZ8WYE7
	 Na+Yd7LXwrM7iYEFDCLJ9QChobolTdKs5XkasLJ3UjnP+K8wv8Pgu/Brc1VLcq+Yvr
	 jOJbCuRDjVLmewvuAX/awIQ4mOG7LzazVe/pITfUzYrHAXzjCsqm+WZ1rUzgpzUkw4
	 2Kotr8eMV3PBA==
Date: Wed, 16 Dec 2026 16:50:07 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>, Randy Dunlap
 <rdunlap@infradead.org>, Jani Nikula <jani.nikula@intel.com>, Vadim
 Fedorenko <vadim.fedorenko@linux.dev>, Arkadiusz Kubalewski
 <arkadiusz.kubalewski@intel.com>, Jiri Pirko <jiri@resnulli.us>, Ivan
 Vecera <ivecera@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v7 01/14] dpll: dpllsim: Add simulated DPLL
 device driver
Message-ID: <20261216165007.703d9700@kernel.org>
In-Reply-To: <20261207120849.1074905-2-poros@redhat.com>
References: <20261207120849.1074905-1-poros@redhat.com>
	<20261207120849.1074905-2-poros@redhat.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon,  7 Dec 2026 13:08:36 +0100 Petr Oros wrote:
> +The dpllsim driver provides simulated DPLL devices for testing the DPLL
> +subsystem and its userspace tooling without real hardware, similar to
> +what netdevsim provides for network devices.

netdevsim is very explicitly not for testing of user space tooling.
Please update this ASAP to follow what the actual netdevsim policy 
is.
