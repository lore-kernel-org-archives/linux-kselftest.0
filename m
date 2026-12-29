Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567747;
	b=Mulv4e+bD3+MHp34l6AlnkCRWiudPGEqhyU2F1wBW//7L1MZRPze/eaPyFHyFh2uc+zs
	 3L5EXcDfDg7br+7j/tKje07BfUzQ3QxLm5ZwXoPZSTxVQ3G70ZbYxx6b6rL2vc+SX/aq6
	 96uNAIB4rrMiqdrvvW1XHPSeaFoLHKjbP2uMMQ0XRvZqZ8Xk4bELebg2ujZrm29ZGie3C
	 jVgSby0t7kgNywWTsAu2R2vtJN/eXh6TY0j9fWBKSEWMXUJ3sBoqlDBDgPIH2OGhQXrKa
	 aPIpLsfz4H+Q8hzgPMyh+S2Nknb2hLmlv21wE77qYxmqfeATQCvKwWxdZpGnCwQNVqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567747;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=myGLfOEtfRWlQEw0hu4x/XfAuaMUzs/4LXQh51iI7fA=;
	b=GVcMz1NAKfM6bf60yxrFrp+S3StsGSdI0EX3VDTJm7JtRp6ZNSQeYyBuOP2FETx4xs7d
	 dNbcsMM2RGYpdjHA6kUeaPVXl1r1li15mMm4USkt7OLL7jskmcuSRqUAWOUI7oKy1pHuX
	 q73lrYQW/QQ/TMusXmjEpfZgVTXkSS2J/tv6FjCAzVfQz+wIg0b+N3P0WESCLnc8KIPFb
	 oHy8yw4M0IsNlMMsfeSI9kNU8Wm99OnWZeW6KaZ8Gm/HCzUrEBMyYcuK6Y/KVLFtdNlwL
	 rs9YXo7gl7uOH7Uh3cy+MsrO0WTbAMzr0quTdrpYVVrBMXS/5Ua1y0cgcZOt+aFQDew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTkxGyuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6068A606A684;
	Tue, 29 Dec 2026 18:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTkxGyuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 501E41F000DD;
	Tue, 29 Dec 2026 18:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567746;
	bh=myGLfOEtfRWlQEw0hu4x/XfAuaMUzs/4LXQh51iI7fA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PTkxGyuc/QiPm1SeLP2W7GRKBI513yBQFGvXoZfpTFCtt2Q2wbN9elnEO6/YuWACd
	 eoVFaO1ofvnIeX5ekBG88QavqkrDQYhccQAoO+7hu5MSep7OZLZAB7t3P0FA3c9mNi
	 GTZhObqOfA2PjnNsRahsvVLmM7FJzDg4pWBTB2k5iVekzvGNohhc9nlRGKR0+kTvDg
	 1FSNZpC4/6iIa//ytNQsoaaGg1A2qOdNkBu7ptdrCmnEh+b1u5buSArD2TYUdHM7HL
	 7172Y9xSRgN8XY1ccUxfK+PhyV4wYj0BEWUlEi9RZ7pMy7lJBFM1Am+NIbqdnUdM5C
	 jTzC0rpZzToIw==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org
In-Reply-To: <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772927.942462.1650507882808550183.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=584; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=ppCdNxmtvRWYfpPE+TBCJZpwaDgX6dUTvrgLaNW9D60=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/c101wAerUqzjPqvddQRDq5jzoxSWRAFLymK
 eaCpNTXTQqJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3NQAKCRC7dyhM23N6
 3m85D/4+M6kfUEg2HU0AbjYImuN/n9C+iHXQn0d3dvfDXEslet+61OmTBdkXlCZiGsPHCxOhGht
 zAAI+/J/jzRun5F1gNkGnSpe6d57FCG3+cRMnN+jgPi7BaDvk1maNTTzaLInKISD7xzuQXCyGx9
 PBetvBQPecXBchVygY1fwG0o6hCrZnIwQnFT9vqG9dtMCCnsw6oIyXFWXjbQ7QMTsL9AGTA3Vr4
 n1SO88ymX0uLz7S1eKytQ2pCtYJDYlwTrKyvzdwt6wc7GdzQsbCxsjfXXezSNVrNSVMurQh6tiJ
 HOgJzc5cVIGYBo5FM/mT5YCACMtasplkOM4DaoxOM+/+lFkCs5cX9DFJ+1iOaREJnR9NZdxV/M4
 YJjdNCEY5PpyFOFWddxQhP5LDmbTJ4akwvxyKTUL/lPmx4YURRMx31lj3/OjIfK6ag7FFWTlww4
 xj+s7IC7JlHHhOBcgqkRIvMR2RtD4cG5CVOn119md9DZptdxmHP7yETVgg/b25cRBQPNBQIr6RS
 9GeKzSuK93jsVIcwVoJOnAc/NCHfcPAa4hIhO1JHjrUxOAzdVH9vjZxhoLePjL1GeoSPzqmxumJ
 8hceiA91vWfuGziyUAYzQJ7mhUN8IJu8Um898whYXFEq7LCccO7AI7zwlkEwgmPNx1jyxuVKjyB
 K01aFexsjP48HCA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Tue, 29 Dec 2026 16:20:58 +0000, Chris Down <chris@chrisdown.name> wrote:
> Extend the handover stats test to cover the new files. On the first
> boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
> sizes 0. After the kexec, the handover should be revived and
> liveupdate_num should be 1.
> 
> restored_size should grow by at least a page each time a memfd is
> retrieved or dropped. The memfd in the unclaimed session is retrieved
> last, once everything else is done.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

