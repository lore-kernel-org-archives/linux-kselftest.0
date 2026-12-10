Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861457;
	b=aee0ATKq1ai9rTxDdyMsOMo/EpXsPlReIjFlk6uMq0yyoGYi7colpg+buWcWUWvygwdL
	 8WYHuYp/pKz73b2NIGGu4kn3glzbwR7GSAAbbwqJ87P5VrBceOgZ7jV2qY+exBVwMGvqc
	 4MH/cf0vIm7zjfPQH0cHDh+ic80sHOgtpvEWHLSOfVO2nBgbXVs0BjRW1KWSrbT67VazD
	 Yv2CLQoAm1dwZoK/GuGwczID4RRgZBQ2yhYT8ixouXotd6aF6TB5Ju6Cz3xAJZotrh+og
	 W+KwRAc270sr8IQKln1PTMFfFCgwiDLAfHTl3DMzUB/e5J8SZyzgNfgLDI8ttkartZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861457;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9weYhAs41Sasm9mE4/p1DFijJQDpoUZN9ncamvDfsr8=;
	b=VwE9BN+MXUswLn3e6W2JPRNsKLg82sjIahOlY412Go5ZsPs37VCFgroYwsfSS4iMR0FO
	 8mR2sm1Z6qAqrwlF/f9wDWdq4pZ0pr2aUcgSFVHR7AhmalbWhKh+Gq9vqhTb9bPI67/A7
	 GqIk30On56UsjWhIjLTpSke/lTpQGZSyZCF4FbjULOlYjPaeSdj+XGJKc/1A5i0NxwQn6
	 2FWbooWhGNQSl9qe9X1/91rQcPwQQacgYuSkBE8v80dvUEMwf8QRvgTnc+EwXma1R8k+G
	 qOIKV680hSgWVH6m90iOhKokCm6UikvhfQw7hD8YxoS8yHKzKPoyjMfplTZiHqr7sWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dw53QEWc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1F5606A31D;
	Thu, 10 Dec 2026 00:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dw53QEWc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED74E1F00A06;
	Thu, 10 Dec 2026 00:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861456;
	bh=9weYhAs41Sasm9mE4/p1DFijJQDpoUZN9ncamvDfsr8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dw53QEWcObJa5j0p1GnCWButQxVmrY/V3xsLfgCdYLw0gOO9OZnvOU8B2vm7OLHsU
	 C1B6Taw4sDNZOIPZ9BBXvqAZDU5cHoXtksa5d4xMrLfWBerOFUHC2p79Y3m/5dRSlr
	 7DMVs811BrKZQoHdtkmBr8Dr5GDHdXyhIDRxWyAHWcqWQXg9DqnYtgz9PV9XTe5xOk
	 d+OzKbop3dP/mn+Rhiu2jhemxKzCAGN9x1FGBTZxMPXaNLk78XeSUIZ/2+adwlkLKK
	 glkkgMzxdz8j3oeTdVRAN/vA44zEaK4aLe77uXg0+Qyzo399Tx7uA3cfdcsnG4NzFC
	 OndgLQTR8qpoA==
Subject:
 Re: [PATCH net-next v7 01/14] dpll: dpllsim: Add simulated DPLL device driver
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 shuah@kernel.org, rdunlap@infradead.org, jani.nikula@intel.com,
 vadim.fedorenko@linux.dev, arkadiusz.kubalewski@intel.com, jiri@resnulli.us,
 ivecera@redhat.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 10 Dec 2026 00:10:55 +0000
Message-ID: <179686145546.3148.2200595601047396201@kernel.org>
In-Reply-To: <20261207120849.1074905-2-poros@redhat.com>
References: <20261207120849.1074905-2-poros@redhat.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] dpll: dpllsim: built-in device collision in dpll_device_get()

--

> diff --git a/drivers/dpll/dpllsim/dpll.c b/drivers/dpll/dpllsim/dpll.c
> --- /dev/null
> +++ b/drivers/dpll/dpllsim/dpll.c
> @@ -0,0 +1,89 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * DPLL simulator - DPLL subsystem interface
> + * Copyright (c) 2026 Red Hat, Inc.
> + */
> +
> +#include <linux/cleanup.h>
> +#include <linux/dpll.h>
> +#include <linux/module.h>
> +
> +#include "dpllsim.h"
> +
> +static int dpllsim_mode_get(const struct dpll_device *dpll, void *priv,
> +			    enum dpll_mode *mode,
> +			    struct netlink_ext_ack *extack)
> +{
> +	struct dpllsim_dev *sim = priv;
> +
> +	guard(mutex)(&sim->lock);
> +	*mode = sim->mode;
> +	return 0;
> +}
> +
> +static int dpllsim_lock_status_get(const struct dpll_device *dpll, void *priv,
> +				   enum dpll_lock_status *status,
> +				   enum dpll_lock_status_error *status_error,
> +				   struct netlink_ext_ack *extack)
> +{
> +	struct dpllsim_dev *sim = priv;
> +
> +	guard(mutex)(&sim->lock);
> +	*status = sim->lock_status;
> +	*status_error = sim->lock_status_error;
> +	return 0;
> +}
> +
> +static const struct dpll_device_ops dpllsim_dpll_ops = {
> +	.mode_get = dpllsim_mode_get,
> +	.lock_status_get = dpllsim_lock_status_get,
> +};
> +
> +/*
> + * The unwind of a failed deploy uses goto, which include/linux/cleanup.h
> + * says not to mix with the scoped lock helpers, so the lock is taken by
> + * hand here.
> + */
> +int dpllsim_dev_deploy(struct dpllsim_dev *sim)
> +{
> +	struct dpll_device *dpll;
> +	int err;
> +
> +	dpll = dpll_device_get(sim->clock_id, 0, THIS_MODULE, &sim->tracker);
> +	if (IS_ERR(dpll))
> +		return PTR_ERR(dpll);
> +
> +	/* From here on the configuration is frozen */
> +	mutex_lock(&sim->lock);
> +	sim->dpll = dpll;
> +	mutex_unlock(&sim->lock);
> +
> +	err = dpll_device_register(sim->dpll, DPLL_TYPE_PPS,
> +				   &dpllsim_dpll_ops, sim);
> +	if (err)
> +		goto err_put_dpll;
> +
> +	mutex_lock(&sim->lock);
> +	sim->registered = true;
> +	mutex_unlock(&sim->lock);
> +
> +	return 0;
> +
> +err_put_dpll:
> +	dpll_device_put(sim->dpll, &sim->tracker);
> +	mutex_lock(&sim->lock);
> +	sim->dpll = NULL;
> +	mutex_unlock(&sim->lock);
> +	return err;
> +}
> +
> +void dpllsim_dev_undeploy(struct dpllsim_dev *sim)
> +{
> +	scoped_guard(mutex, &sim->lock)
> +		sim->registered = false;
> +
> +	dpll_device_unregister(sim->dpll, &dpllsim_dpll_ops, sim);
> +	dpll_device_put(sim->dpll, &sim->tracker);
> +	scoped_guard(mutex, &sim->lock)
> +		sim->dpll = NULL;
> +}

[Severity: High]
With CONFIG_DPLLSIM=y, THIS_MODULE is NULL here. It is also NULL for
any built-in hardware DPLL driver. zl3073x, ice, mlx5 and ptp_ocp all
call dpll_device_get() with device_idx 0 and THIS_MODULE.

dpll_device_get() deduplicates on clock_id, device_idx and module
only. So if userspace writes the clock id of a built-in hardware DPLL
into clock_id, dpllsim_dev_deploy() gets the hardware driver's struct
dpll_device back instead of a new one. The documentation describes
that setup as supported. dpllsim_clock_id_in_use() cannot catch it,
because it only looks at the other dpllsim instances. Your own comment
above that function describes the same aliasing, it just does not stop
at the dpllsim instances when both drivers are built in.

dpll_device_register() then does two things to the hardware device:

- it overwrites dpll->type with DPLL_TYPE_PPS
- it appends dpllsim_dpll_ops and sim to dpll->registration_list

dpllsim can end up first on that list, for example:

- dpllsim goes live before the hardware driver probes (deferred probe,
  rebind)
- the hardware driver unregisters while dpllsim stays live

Then dpll_device_ops() and dpll_priv() return the dpllsim entries.
The hardware pin callbacks cast the struct dpllsim_dev to their own
private struct. For example, zl3073x_dpll_nco_pin_operstate_on_dpll_get()
treats it as a struct zl3073x_dpll and reads past the end of the
allocation.

dpllsim_dpll_ops also has no freq_monitor_get/set. Pins with
measured_freq_get then hit the WARN_ON in dpll_pin_register(), or a
NULL dereference in dpll_msg_add_measured_freq(). And
dpll_device_unregister() from the hardware driver skips the delete
notification while dpllsim is still registered.

It needs root to trigger, but it silently corrupts a real device. The
sentence in dpllsim.rst about a lookup by the clock id matching both
devices is only true for a modular dpllsim.

How do you want to handle this? Restricting DPLLSIM to modular builds
would keep the module pointer distinct. A check in the deploy path
alone would not cover the case where dpllsim goes live first and the
hardware driver probes afterwards, since the hardware driver would then
get the dpllsim device. Is there another key you could pass to
dpll_device_get() that cannot collide, or should the core help here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120849.1074905-1-poros%40redhat.com
